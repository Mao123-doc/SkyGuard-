# 演示用：重置后一次性写入 44 个启用区域观测，并把指定区域拉到高占用（默认 92%）
# 用法：powershell -ExecutionPolicy Bypass -File scripts\demo-overcapacity.ps1
#   自定义多个区域：-OverridesJson '{"R_S05_L1_CREST":{"count":1800,"confidence":0.9}, ...}'
param(
  [string]$Region = 'R_GATE_01_PLAZA',
  [int]$Count = 6200,
  [double]$Confidence = 0.9,
  [string]$OverridesJson = ''
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$curl = 'C:\Windows\System32\curl.exe'
$api = 'http://localhost:8010/api/v1'

# 1) 登录拿 token（前端存的是 admin_token，接口字段是 access_token）
$login = & $curl -s --noproxy '*' -H 'Content-Type: application/json' `
  -d '{"username":"admin","password":"skyguard2026"}' "$api/auth/login" | ConvertFrom-Json
if (-not $login.access_token) { throw '登录失败：检查 admin 账号配置' }
$headers = @('-H', "Authorization: Bearer $($login.access_token)")

# 2) 先 reset：清掉 5 分钟窗口内的历史观测，避免 conflicting_observations 把整机判成 DEGRADED
& $curl -s --noproxy '*' -X POST @headers "$api/safety/reset" | Out-Null

# 3) 合并 base + overlay 的 simulation_baseline，得到全部 44 个启用区域
$base = Get-Content (Join-Path $root 'data\scenarios\hankou-marshland-v752-base.json') -Raw | ConvertFrom-Json
$overlay = Get-Content (Join-Path $root 'data\scenarios\hankou-mvp.json') -Raw | ConvertFrom-Json
$obs = [ordered]@{}
foreach ($p in $base.simulation_baseline.PSObject.Properties) { $obs[$p.Name] = @{ count = [int]$p.Value.count; confidence = [double]$p.Value.confidence } }
foreach ($p in $overlay.overrides.simulation_baseline.PSObject.Properties) { $obs[$p.Name] = @{ count = [int]$p.Value.count; confidence = [double]$p.Value.confidence } }
if (-not $obs.Contains($Region)) { throw "区域不存在：$Region" }
$obs[$Region] = @{ count = $Count; confidence = $Confidence }

# 3.5) 可选：按 JSON 覆盖多个区域（同一批写入，不会触发冲突判定）
if ($OverridesJson.Trim()) {
  $custom = $OverridesJson | ConvertFrom-Json
  foreach ($p in $custom.PSObject.Properties) {
    if (-not $obs.Contains($p.Name)) { throw "区域不存在：$($p.Name)" }
    $obs[$p.Name] = @{ count = [int]$p.Value.count; confidence = [double]$p.Value.confidence }
  }
  "自定义覆盖区域数 = " + ($custom.PSObject.Properties.Name).Count
}

# 4) 一次性批量写入（同一时刻写入，不会互相冲突）
$body = @{ observations = $obs } | ConvertTo-Json -Depth 5 -Compress
$tmp = Join-Path $env:TEMP 'skyguard-overcapacity.json'
$body | Out-File -Encoding utf8 $tmp
$write = & $curl -s --noproxy '*' @headers -H 'Content-Type: application/json' `
  --data-binary "@$tmp" "$api/safety/observations/simulate" | ConvertFrom-Json

# 5) 打印结果
$status = & $curl -s --noproxy '*' "$api/safety/status" | ConvertFrom-Json
"写入区域数 = $($write.observations.Count)"
"state      = $($status.state.state)"
"plan       = $([bool]$status.plan)"
"publishable= $($status.state.publishable)"
"可发布     = $($status.state.publishable)"
"观测窗口   = 90 秒内有效"
"→ 现在刷新 http://localhost:5173/live"
