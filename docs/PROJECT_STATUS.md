# SkyGuard 项目当前状态

> **唯一事实来源（Single Source of Truth）**：本文件描述项目当前真实状态。  
> 研发规则与长期目标见 [`AGENTS.md`](../AGENTS.md)；安全边界见 [`LIMITATIONS.md`](LIMITATIONS.md)、[`MVP_LIMITATIONS.md`](MVP_LIMITATIONS.md)；
> 技术主张等级见 [`research/CLAIMS.md`](../research/CLAIMS.md)。  
> 最后核对：2026-11-14（数据来自仓库文件与脚本，不复制旧报告）。

## 1. 项目定位

SkyGuard 是面向**大型活动散场与城市滨水空间人群疏散**场景的主动感知、风险评估与可信疏散辅助决策**研究原型**。

当前默认场景为 `data/scenarios/hankou-mvp.json`（武汉汉口江滩，44 区域 / 78 通道 / 11 出口；面积与容量为合成/估算数据，未现场标定）。
该文件派生自 V7.5.2 冻结研究场景 `data/scenarios/hankou-marshland-v752-base.json`，几何与容量参数一致，仅补充 MVP 岗位技能、调查联合配置与演示序列；冻结场景及其证据哈希不得修改。

长期目标是构建融合 AI Agent、主动感知、多区域风险协同决策、华为昇腾边缘推理与人工安全审批的完整系统，
争取达到华为 ICT 创新赛全国一等奖竞争力。

> **一等奖是研发目标，不是已取得的成绩，也不是可以保证的结果。**

当前**不是** Production Ready，不是应急指挥系统，不能替代现场指挥员判断，不能用于真实疏散指挥。

## 2. 当前研发阶段

| 阶段 | 已实现 |
| --- | --- |
| MVP | 完整业务闭环：感知 → 预测 → VoI → 人员/工单 → 审批 → 执行 → 反馈 → 重新评估 |
| V6 | 多区域风险图、联合 VoI、序贯调查、空间预测、MCP 15 工具 |
| V6.1 | 科研级审计、公平预算实验、统计纠偏、严格滚动预测、来源审计 |
| V6.2 | 30 个独立随机种子、V6.1 证据冻结、URL 来源审计、数据治理、竞赛交付；证据冻结 |
| V6.3 | 一致性审计、V6.2 基线冻结、真实公开数据集评测（ShanghaiTech Part A） |
| V6.4 | 公平 VoI 复跑（相同动作覆盖 + 观测采样）、AgentArts 官方契约与有界多步、MCP HTTP 共享状态、预算与证据生命周期加固 |
| V6.5 | 资源预留与工单闭环、统一事务状态与崩溃恢复、AgentArts 重试/SSE、V6.5 预测实验、感知→决策适配器、安全与部署加固 |
| V7.0 | 研究级预测集成（Kalman/ARIMA/Holt-Winters/在线 LSTM/regime/conformal/漂移）、时间扩展 MPC、拥堵执行反馈、联合 VoI、四个只读预览 API、30 种子实验 |
| V7.1 | 滚动重规划机理 A-G、事件触发与路线稳定性、ACI+变点预测区间、Shadow Mode（默认关闭）、出口/通道/双向压力与红队、数据集许可核验 |
| V7.2 | 路线稳定性 A-F（迟滞/切换惩罚/承诺/自适应）、承诺式求解与紧急覆盖、双向共享容量修正、场馆标定流水线、Shadow 回放压力、AgentArts 契约 stub + ONNX CPU 链路、红队加固；版本冻结 |
| V7.3 | 自适应稳定性/振荡惩罚/风险加权/动态容量、JSON-CSV-视频-公开-授权导入、Shadow 运营验证、AgentArts 幂等、ONNX checker/OM 元数据、系统红队 |
| V7.4 | 执行感知承诺门控、Pareto 份额扫描、风险触发承诺释放、区域选择性承诺、Surge/regime 检测对照、标定质量（时钟/缺失/可靠性/动态计划）、生产检查与浏览器 E2E |
| V7.5 | 低误报检测（双阈值/持续性/多传感器/SPRT/自适应 CUSUM）、区域选择性承诺、紧急状态机、多目标 Pareto、多传感器融合 fail-closed、V7.5 红队与证据 |

**当前定位：Research Prototype Candidate（科研原型候选版本）+ 真实数据感知评测（单一公开数据集）+ V7.5 风险自适应研究，不是 Production Ready。**
当前版本 `v7.5.0-research.1`（`VERSION`）；V7.2 基线仍由 `evaluation/v72/baseline_snapshot/` 固定。

## 3. V6.2 实际成果（经仓库文件复核）

### 3.1 证据与可复现性

| 项 | 实际值 | 来源 |
| --- | --- | --- |
| 独立随机种子 | **30**（`20261105`–`20261134`） | `evaluation/v62/run_metadata.json` |
| 证据文件 | **46** | `evaluation/MANIFEST.json` |
| 原始体积 | **33,399,438 bytes ≈ 31.85 MiB** | 同上 |
| gzip 估算 | **1,743,583 bytes ≈ 1.66 MiB** | 同上 |
| SHA-256 完整性 | **46/46** | `manifest:evidence --verify` |
| 实验一致性 | **134/134** | `verify:evidence` |
| V6.1 冻结复跑 | **5/5 实验统计量一致** | `evaluation/v62/v61_replay_comparison.json` |
| 后端测试 | **104/104** | `evaluation/release/v62_backend_tests.log` |
| 前端测试 | **8/8** | `evaluation/release/v62_frontend_tests.log` |
| TypeScript / 构建 / Demo / MVP Demo / Benchmark | 全部通过 | `evaluation/release/test_results_v62.tsv` |

### 3.2 统计口径（必须按此引用）

多区域 VoI（30 seeds × 40 trials = **1200 配对**，目标轮换策略）：

| 指标 | 多区域 | 单区域 |
| --- | --- | --- |
| 风险降低均值 | **0.2154** [0.2106, 0.2201] | **0.0472** [0.0456, 0.0487] |
| 成本均值 | 0.5838 | 0.2528 |
| 效率（收益/成本） | 0.3785 | 0.2868 |
| 覆盖区域 | 6.74 | 1.59 |
| 最坏区域终风险 | 0.0932 | 0.1094 |

- 配对差 trial 级：**0.1682** [0.1636, 0.1728]，Cohen's d_z=**2.06**。
- 聚类 Bootstrap（按 seed）：**[0.1626, 0.1737]**。
- 效率差：**+0.0917** [0.0755, 0.1079]。
- **注意**：单区域风险降低均值是 **0.0472，不是 0**；`0` 不是本项目记录过的单区域均值。
- **设计敏感性**：V6.1 同目标策略下效率差不显著（V6.1 单区域 0.030 / 多区域 0.189）；V6.2 轮换目标后效率差为正。
  两套结果必须并列报告，不能只引用有利的一套。

序贯调查（30 seeds × 60 trials，失败率 0.3，2 次尝试预算）：

| 指标 | 实际值 |
| --- | --- |
| 任务成功率（至少一次信息性证据） | **0.9089** |
| 风险检测准确率（后验最大假设=真实假设） | **0.7767** |
| 决策准确率（后验最优决策=真实最优） | **0.9600** |
| 预算耗尽率 | **0.0911** |
| 平均尝试次数 | 2.0 |
| 平均失败次数 | 0.609 |

- **90.89% 是“任务成功率”，不是“风险检测正确率”**；9.11% 是“两次尝试内未获得信息性证据”的比例。
- 相同尝试预算下，重试与不重试的成功率没有差异；V6 的 91% vs 68.6% 是 2 次 vs 1 次尝试的差异，不是重试效应。

### 3.3 V6.3 真实数据感知评测（新增）

- 数据集：ShanghaiTech Part A 官方 test split，182 图。
- 模型/权重：P2PNet 官方仓库 + 官方 SHTechA 权重，CPU。
- 结果：**MAE 57.2418 / RMSE 96.0415 / NAE 0.1319**；定位 F1 @8px 0.7405；
  平均模型前向延迟 966.786 ms，FPS 1.034。
- 复跑：182/182 张预测人数完全一致；per-image 复算 6/6 通过。
- 证据：`evaluation/real-data/`、[`docs/REAL_DATASET_EVALUATION.md`](REAL_DATASET_EVALUATION.md)。
- **边界**：公开数据集 + 官方权重，不是 SkyGuard 自训练模型，也不是真实场馆实测；
  数据集许可 UNVERIFIED，不再分发。

### 3.4 V6.3.1 感知回放展示接入（2026-11-08）

- 新增 `data/perception/citystreet-display/`：CityStreet（香港城市大学 VISAL）C3 机位
  2280–2339 帧的派生显示数据，60 帧 / 13 区域 / 4119 条逐人点位，附 `PROVENANCE.json`。
- 新增只读 API `/api/v1/perception/displays[/:id][/frames][/basemap]`，
  与 `/safety`、`/mvp` 完全隔离，不进入规划器与独立校验器。
- 新增前端「感知回放」面板（时间轴 + 热力 + 区域查询），永久标注
  `DEMO 回放 · 非实时`、`无真值标注`、`许可 UNVERIFIED`。
- 测试：后端 **116/116**（新增 12 条感知回放用例），前端 **15/15**（新增 7 条）。
  `npm run demo`、`npm run demo:mvp`、`npm run build` 均通过。
- 版本比对基线说明：`evaluation/release/v62_*` 冻结日志里的 104/8 是 V6.2 时点快照，
  不因本次新增用例而修改。
- **边界**：只证明"派生数据 → API → 前端展示"链路与 fail-closed 治理可用。
  无真值标注、配准近似（偏差约 4.4 m / 5.3 m）、时间基为推算值，
  **不得**据此报告精度，也不得表述为真实场馆实时接入；航拍底图许可未确认，未入库。

## 4. 核心研究成果与限制

### 4.1 多区域 VoI

- 总风险收益：**条件性支持**（30 种子配对，总收益更高）。
- 单位成本效率：**对调查目标选择策略敏感**。
- V6.1 同目标与 V6.2 目标轮换必须并列报告；不得宣称“多区域全面更优”。
- 覆盖权重（目标 1 / 邻居 0.5 / 全局 0.3）与风险传播系数是**未标定启发式**。

### 4.2 序贯调查

- 预算、冷却、指数退避、证据冲突机制已实现并有测试。
- **相同尝试预算下，重试没有证明能提高成功率**。
- 必须区分：任务成功率、风险检测率、决策正确率、预算耗尽率。
- 失败/负面结果保留在原始数据中。

### 4.3 预测

- 严格滚动验证（每个起点只用过去数据选择方法与区间）。
- 自适应方法在 **stable / decline / missing** 场景有优势。
- **Persistence 在 surge / periodic 场景仍有竞争力**。
- 90%/95% 区间覆盖率未稳定达到名义水平；**不得用于安全告警阈值**。

### 4.4 风险图

- 区域图、容量/距离边权、3 步传播已实现；damping/覆盖权重敏感性已测。
- 当前属于**未标定的运维启发式模型**。
- **不得描述为已验证的真实人群传播规律**。

### 4.5 感知

- 人群计数/定位评测流水线已实现（MAE/RMSE/NAE、P/R/F1），并已在 ShanghaiTech Part A test 上实际运行。
- 结果：P2PNet 官方 SHTechA 权重 MAE 57.2418 / RMSE 96.0415 / NAE 0.1319（CPU，182 图，二次复跑一致）。
- **这仍是公开数据集 + 官方权重**，不是自训练模型，也不是真实场馆精度；NWPU/UCF-QNRF/Part B 未运行。
- CPU 视频计数（MOG2）仍是运动前景计数，不是专用人群计数模型。
- 单张图人数→区域密度必须经过面积与摄像机标定；未标定输入会被压置信度并触发 DEGRADED。
- 单机位回放展示数据（CityStreet C3）已接入前端，但**只有展示链路**：60 帧、13 区域、无真值，
  不能用于精度评测，也不与场景的 zones/corridors/exits 对应。

## 5. 当前外部阻塞

| 阻塞 | 状态 |
| --- | --- |
| AgentArts 真实租户/凭证/官方 API | **未接入**；官方运行时调用契约已实现并有 stub 契约测试，无真实租户与已发布运行时 |
| 昇腾 NPU/CANN/`.om` | **未实机**；仅探针与推理契约 |
| 真实场馆测绘与标定人流 | **无**；场景为合成 |
| 公开数据集评测 | **ShanghaiTech Part A 已完成**；NWPU-Crowd/UCF-QNRF/Part B 未运行；数据集许可未核验 |
| 感知回放数据的真值标注 | **无**；CityStreet C3 派生点位无逐帧标注，不能报精度 |
| 航拍底图许可 | **未核验**；`orthophoto-z20.jpg` 不随仓库分发，需部署方自行确认许可 |
| Docker / CI 实机验证 | Docker daemon 未启动；CI 未在真实仓库运行 |
| 专业消防安全评审与真实演练 | **无** |
| AgentArts/昇腾/无人机实机结果 | **未验证**，不得对外宣称 |

来源 URL 审计：38 条中 28 条可达；S15/S18 华为页面 404，8 条 403/网络失败，详见
[`research/SOURCE_AUDIT.md`](../research/SOURCE_AUDIT.md)。

## 6. 下一阶段研发方向

### P0（必须先做）

1. **修复 V6.2 数字口径问题**：任何材料引用多区域/序贯指标时，必须带上策略、预算、样本量和定义；
   单区域均值写 0.0472，不得写 0；成功率和检测率不得混用。
2. **真实公开数据集人群计数评测**：ShanghaiTech Part A 已完成；继续 NWPU-Crowd/UCF-QNRF/Part B 与 CSRNet 对照，并核验许可。
3. **AgentArts 真实接入**：租户、凭证、官方 API、工作流与 Trace。
4. **昇腾 CANN 实机推理**：模型转换、`.om`、精度/延迟/功耗。

### P1

5. 真实场地建模与参数标定（区域/通道/出口/容量/人员）。
6. 竞赛演示视频、论文定稿与答辩材料。
7. 系统部署与可靠性验证（Docker/CI、多实例、持久化、E2E）。

### P2/P3

- 交互体验、附加功能、非核心优化；不得以 UI 或代码规模牺牲安全、真实性与可复现性。

## 7. 状态维护规则

### 2026-11-06：竞赛改进设计完成，尚未实施

- 新增 [竞赛改进执行方案](ICT_IMPROVEMENT_EXECUTION_PLAN.md)，细化预算准入/预留、证据生命周期、真实 AgentArts 编排、事务与续接、公平实验和现场任务验证；保留原 30 天计划与冻结实验。
- 本轮核对基线 `200d6dd`；本次对话重新运行 `npm test`，后端 104/104、前端 8/8 通过。未重新运行全部实验、构建或实机验证。
- 代码仍存在候选动作预算预检缺口、场景/参数硬编码、平台单步调用及实验观测权限不一致问题，见新方案 G01–G11；文档完成不代表这些问题已修复。
- 已确认存在公开 AgentArts 运行时 API 与自定义 MCP 文档；上文“无公开 API 文档”的旧阻塞表述已过时。真实租户调用与完整业务闭环仍未验证，不能升级平台接入状态。
- `ops.ts` 已有可选 JSON 工单快照，`config/security.ts` 已有限流实现；旧局限文档中“纯内存/无限流”的笼统表述需要按模块修订。跨工单、预算、会话、事件的事务恢复仍是待实施设计。
- 新方案 D1 为 2026-11-06、D30 为 2026-12-05；内部首包目标 11-28，不代表赛事作品截止。研究主张等级保持不变。

### 维护约定

- 每次重要里程碑完成后更新本文件；
- 数字必须来自脚本/原始数据，不得复制过时报告；
- 保留负面结果与失败案例；
- 外部验证状态变化时，同步更新 [`research/CLAIMS.md`](../research/CLAIMS.md) 与本文件。

### 2026-11-08：前端工作台视觉优化

- 指挥中心适配 DS-Bot 中性深灰层级：文字导航、统一控件、扩大态势区、整理回放与业务面板；窄屏单列重排，数据表局部横向滚动。
- 保留 API 数据、合成/非实时标识、安全四态和权限行为；没有新增算法、平台或实机验证主张。未生成装饰性场馆图片。
- 验证：后端 116/116、前端 15/15，安全 demo、MVP demo 与构建通过；Chrome 检查桌面与窄屏布局。

### 2026-11-08：前端竞赛级视觉重构

- 建立统一设计系统：深空海军蓝底、青绿强调色、独立安全语义色（正常/关注/降级/拒绝）、等宽数字与分层面板；新增纹理底纹、状态脉冲、地图网格与路线辉光，同时保留减少动态效果的无动画回退。2026-11-09 起默认配色改为「指挥白」，深空/极夜/苔原作为可选预设。
- 重排首屏信息层级：关键指标独立为五联 KPI 带；主工作区保持“感知输入 / 态势图 / 决策”三列，在 1440 宽度仍维持三列；右列优先展示决策状态与独立校验，视频与非实时占位后置。
- 重构感知回放画布比例、业务闭环面板（Agent 待命态、摄像头/人员双栏、工单与基准结果）、登录页（品牌叙事 + 操作员表单）与工作人员移动端视觉。
- 保留全部 API 数据、合成/非实时/无真值标识、安全四态与权限行为；未新增算法、平台或实机验证主张，未生成装饰性场馆图。
- 验证：前端 15/15 测试通过、`npm run build` 通过；Chrome 检查 1680×1050、1440×900、375×812 布局与浅色主题，无控制台错误。未重跑后端测试、实验或安全 demo。

### 2026-11-09：交互与滚动回归修复

- 地图滚轮缩放改为原生非 passive 监听：缩放时阻止页面滚动，到达缩放边界后恢复页面滚动；缩放上限统一为 3×，与工具按钮一致。
- 地图拖拽补指针捕获、按钮状态判断与拖拽/点击区分，避免拖出地图后卡住、拖动结束误选区域；平移加入边界钳制，防止把场景拖出视口。
- 触屏在 1× 缩放时允许页面纵向滚动，放大后才接管平移；区域键盘 Space 选择不再连带滚动页面。
- 右侧决策列与横向数据表/导航分别使用 `overscroll-behavior(-x): contain`，避免滚到面板尽头后整页跳动；嵌套时间线保留向父级滚动的自然链条，避免多层滚动陷阱。
- 主题弹层支持点击外部与 Esc 关闭；反馈弹窗支持 Esc 关闭，且仅在提交成功时关闭，失败保留用户输入。
- 修复无效/未来时间戳显示为 `NaNh 前` 的问题；地图语义角色由 `img` 改为可包含交互区域的 `group`。
- 验证：前端 15/15 测试与构建通过；Chrome 验证滚轮事件在缩放时 `defaultPrevented=true` 且页面 `scrollY` 不变、到边界时恢复滚动、拖拽后点击被抑制而普通点击仍可选区、触屏 `touch-action` 随缩放切换。

### 2026-11-09：V6.4 工程与实验加固（G01–G06/G08/G09 实施）

本轮以实际代码与运行结果为准，未修改 V6.2 冻结实验目录。

**已实施并验证**

1. **预算准入（G04）**：新增 `backend/src/services/mvp/budget.ts`，统一为
   `used + reserved + candidate <= max`；修复“0.9 + 1.0 在 1.0 上限下被放行”的越界缺口。
   本地 Agent、序贯会话、多区域决策共用同一判定；新增 `budget.test.ts` 与
   `agent-budget.test.ts`（`max_actions=1` 只执行一轮）。
2. **参数来源（G05）**：多区域覆盖权重（邻居 0.5 / 全局 0.3）与证据冲突参数
   （10 分钟窗口 / 0.5 混合）移入场景 `investigation.coverage_weights` / `investigation.conflict`，
   输出标注 `coverage_weight_source` 与 `blend_source`；缺省时明确标记 `legacy_default`。
3. **场景硬编码（G09）**：AgentArts 请求的 `scenario` 改为加载场景 ID；调查可用性按动作
   `kind` 映射（`availability.ts`），不再写死 `A_CAMERA` 等 ID；控制台一键推演的
   人数序列、容量与事件移入场景 `ui_demos`，缺失时返回明确错误而不是回退硬编码。
4. **AgentArts 官方契约（G01/G02）**：实现 `POST /runtimes/{runtime_name}/invocations`、
   `Authorization`、`x-hw-agentarts-session-id`、`query`/`inputs` 与官方
   `event/data.text` 响应解析；健康成功只标记 `connectivity=reachable`，
   `business_closure.verified` 保持 false；有界多步（默认 4 步）、重复调用停止、
   创建工单后 `awaiting_approval`；`AGENTARTS_AUTO_CONTINUE` 控制反馈后续接。
   仍**无真实租户**，只完成 stub 契约测试，不得升级为平台已接入。
5. **MCP 共享状态（G03）**：新增同进程 Streamable HTTP `POST /mcp`，与网页 API
   共用 `MvpService` 单例；测试验证 MCP 创建的工单可被网页侧读取。stdio 仍保留为开发入口。
6. **持久化（G08 部分）**：Agent 运行记录支持可选 JSON 快照 `MVP_RUNS_FILE`，
   启动恢复、损坏快照不阻断并写审计；工单/人员快照沿用 `OPS_PERSIST_FILE`。
   跨工单/预算/事件的共同事务仍未实现。
7. **证据生命周期（P1）**：`ObservationStore` 忽略完全重复上报（不增加版本），
   按观测时间插入，乱序旧观测不再覆盖较新的最新观测；新增 `observations.test.ts`。
8. **公平实验（G06）**：新增 `backend/scripts/voi-v2-benchmark.ts`
   （`npm run benchmark:voi-v2`），所有策略对同一物理动作获得相同覆盖，
   观测按似然采样，预算准入统一。两次独立运行
   `evaluation/voi-v2/2026-11-08T17-00-16-896Z/` 与 `2026-11-08T17-29-19-101Z/`
   给出相同统计（配对差 0.1265），不覆盖 `evaluation/v62/`；每次运行带独立 `MANIFEST.json`。

**公平复跑结果（合成，30 种子 × 40 trial = 1200 对，目标轮换）**

| 策略 | 风险降低 [95% CI] | 成本 | 效率 | 覆盖区域 |
| --- | --- | --- | --- | --- |
| 单区域 | 0.0446 [0.0429, 0.0464] | 0.2528 | 0.2643 | 1.62 |
| 多区域 | 0.1711 [0.1655, 0.1768] | 0.5868 | 0.2971 | 6.74 |
| 随机 | 0.0909 [0.0858, 0.0961] | 0.3943 | 0.3433 | 4.26 |
| 启发式 | 0.0317 [0.0305, 0.0329] | 0.0800 | 0.3961 | 2.00 |

- 多 − 单配对差 0.1265 [0.1209, 0.1321]，d_z=1.27；效率差 0.0328 [0.0140, 0.0515]。
- **V6.2 的 0.1682 / d_z=2.06 被信息权限差异放大**；多区域总收益仍更高，
  但单位成本效率低于随机/启发式，不得宣称全面更优。两套结果必须并列报告。

**验证结果（2026-11-09 本机）**

- 后端测试 **142/142** 通过；前端测试 **16/16** 通过；
- `npm run build`、`npm run demo`（安全三场景）、`npm run demo:mvp`（MVP 三场景）通过；
- 新增证据：`evaluation/voi-v2/2026-11-08T17-00-16-896Z/` 与 `2026-11-08T17-29-19-101Z/`
  （README、raw、metadata、独立 MANIFEST）；两次运行统计一致。

**仍未完成 / 外部阻塞**

- 真实 AgentArts 租户、已发布运行时、平台 Trace 与完整业务闭环；
- 派发时的资源预留与工单/预算/事件共同事务；
- 真实场馆标定、工作人员用户研究、昇腾实机；
- V6.2 冻结清单未重新生成（历史结果保持不变）。

### 2026-11-09：V6.5 深度工程加固与端到端验证

本轮在 V6.4 基础上继续实施 G05/G08/G01/G11 与感知闭环；未改写 V6.1/V6.2/V6.4 冻结数据。

**1. G05 资源预留与工单闭环（已实现）**

- 工单创建时建立 `ResourceReservation`（人员软预留、预算单位、人员分钟、TTL、场景版本）；
- 审批确认预留；拒绝/取消/过期/失败释放；完成时把预算从“预留”结算为“已用”；
- 新增 `CANCELLED` 状态与取消接口；派发前再次校验人员、上下文与场景版本；
- 幂等键绑定规范化请求指纹：同键同参返回同一工单，同键异参返回 409；
- 并发创建同一人员只成功一个；新增 8 组边界/并发/过期/恢复测试。

**2. G08 统一事务状态与恢复（已实现单实例）**

- 新增 `MVP_STATE_FILE`：一次原子快照覆盖安全观测/事件/方案、工单/预留/预算、Agent 运行、内存审计；
- 临时文件 + fsync + backup + 原子改名；SHA-256 校验、schema 版本、revision 校验；
- 启动依次尝试 primary/backup/temp；全部损坏、部分写入或未来版本时 **拒绝启动**；
- 工单完成与现场反馈处在同一事务范围，只提交一次统一状态；
- 实测：API 创建工单 → 进程重启 → 工单/预留/人员状态恢复；主文件损坏从 backup 恢复；
  两者都损坏时进程退出码 1。跨进程并发写仍不支持。

**3. G01 AgentArts 强化（本地 stub 验证）**

- `select` 对超时/429/5xx 有界重试；4xx 不重试；SSE/流式 `data:` 响应可解析，截断响应显式失败；
- 同一运行所有步骤共用 `x-hw-agentarts-session-id`，步骤 `trace_id` 独立；
- 平台越权工具被本地权限拒绝且无副作用；建单自动补幂等键；人工反馈可触发续接；
- **仍无真实租户/凭证/平台 Trace**，不得升级平台接入状态。

**4. G11 预测实验（evaluation/v65/，30 种子）**

- 6 种机制、5 个基线与自适应滚动选择；严格滚动起点，目标点不参与训练/选择/校准；
- 结果（详见 `evaluation/v65/<run>/README.md`）：
  - 自适应配对平均绝对误差优于 persistence/EMA/damped/blend/linear（差值 -2.4 至 -9.2）；
  - 但**不是任何单一机制的最佳方法**：stable/decline/periodic/noisy 上 linear 最佳，
    surge 上 persistence 最佳，missing 上 EMA 最佳；
  - 95% 覆盖率：stable 0.988、surge **0.738**、decline 0.994、periodic 1.000、
    missing 0.983、noisy 0.979；**surge 明显低于名义值，不得用于安全告警阈值**；
  - 可靠性门槛（区间相对宽度 > 0.5）使 periodic/noisy 的 VoI 预测动作几乎全部阻断；
  - 失败案例保留在 `rows.json` / `worst_cases`。

**5. 感知→决策本地闭环（已实现适配器）**

- 新增 `perception/adapter.ts`：图像/显示帧 → 人数 → 质量门禁 → 区域观测 → 预测 → VoI → 风险；
- 人数只有在“surveyed 标定 + 与场景区域一致面积 + 足够置信度”时才生成可信观测；
  否则写入 `valid=false` 观测并触发 DEGRADED，不伪造密度；
- CityStreet 派生帧可用米制多边形计算演示面积/密度，但无真值、许可未核验、配准近似，
  永远不进入可信安全观测；P2PNet 公开数据集结果只证明图像→人数链路；
- 新增只读 API：`/perception/displays/:id/zone_areas_m2`（在详情中）、
  `/perception/displays/:id/frames/:frameId/quality`、`/perception/real-data/summary`；
- 前端回放面板显示演示面积/密度并明确“未标定，不得用于安全判定”。

**6. 可靠性与部署**

- HTTP MCP 支持 `MCP_HTTP_TOKEN` Bearer；生产未配置 token 时禁用 `/mcp`（fail closed）；
- 生产环境 5xx 不再回显内部错误消息；启动阶段统一状态损坏即退出；
- Dockerfile 设置 `MVP_STATE_FILE`；Docker daemon 当前未运行，**未完成容器实跑**；
- CI 增加 V6.5 预测实验步骤；官方 2026–2027 赛规页面本轮无法检索/访问，**规则核验未完成**。

**验证（本机，2026-11-09）**

- 后端 **175/175**、前端 **16/16**；`npm run build`、安全三场景、MVP 三场景、Python 语法检查通过；
- 启动恢复实测：创建工单后重启，`revision=2`、工单/预留/人员恢复；
- 损坏状态实测：primary+backup 同时损坏时进程拒绝启动（exit 1）。

**仍为外部阻塞**

- AgentArts 真实租户/凭证/已发布运行时/平台 Trace；
- 昇腾 NPU/CANN 实机；
- 真实场馆测绘、工作人员用户研究与专业评审；
- 赛事官方规则/报名/资格确认（本轮检索无可用官方页面）；
- Docker daemon 与真实 CI 运行环境。

### 2026-11-09：V6.5 P0 独立审计修复

- 独立审计（[`V6.5_INDEPENDENT_AUDIT.md`](../V6.5_INDEPENDENT_AUDIT.md)）发现 6 类 P0：
  恢复丢最新状态、事务失败仍提交、只读可被幂等重试绕过、感知门禁可伪造/派生数据可入库、
  生产默认凭证、Docker 上下文含运行时状态。
- 已修复并补回归（`backend/tests/mvp/p0-hardening.test.ts`）：恢复选择最高 revision；
  事务异常整体回滚；只读后拒绝全部写入与幂等命中；感知草稿 HMAC + ingest 重新推导可信性、
  硬拒绝 display_frame；生产弱凭证启动失败；镜像非 root + 数据卷 + `.dockerignore` 排除状态文件。
- 修复后本机验证：后端 **175/175**、前端 **16/16**、构建/安全 demo/MVP demo/Python 检查通过、
  `verify:evidence` **134/134**、冻结根清单 **46/46**。
- **审计 B 节 P1 仍未修复**（改派释放原人员、失败/取消不结算预算、预算字段绕过、幂等键跨用户、
  截断 SSE、续接新会话、多实例丢更新、生产错误回显、平台重试非幂等、预测统计与 surge 覆盖、
  感知判据差异、环境示例）。V6.5 仍为研究原型，不得作为可部署版本。

### 2026-11-09：V7.0 预测、动态规划与联合 VoI（研究实现 + 30 种子实验）

本轮在 V6.5 基础上实施 V7.1/V7.2/V7.3 的可执行部分；未改写 V6.1/V6.2/V6.4/V6.5 冻结证据。

**最终证据运行：** `evaluation/v70/v70-final-20261109T195122/`
（复现：`npm run benchmark:v70`；包含 prediction / planning / joint-voi 三组 JSON、README、独立清单与根 `MANIFEST.json`）。
详细材料：[V7.0 实施报告](V7_0_IMPLEMENTATION_REPORT.md)、[V7.0 算法对照实验报告](V7_0_EXPERIMENT_REPORT.md)、
[V7.0 独立审计](../V7.0_INDEPENDENT_AUDIT.md)。

**1. V7.1 预测引擎（已实现）**

- 新增 `backend/src/services/mvp/forecast-advanced.ts`：Kalman（局部线性趋势）、ARIMA(1,1,0)、
  Holt-Winters（加性趋势 + 可选季节项）、轻量在线 LSTM（隐藏单元 4、截断 BPTT）、
  regime 检测、Page-Hinkley 输入漂移 + 误差漂移、split-conformal 区间、状态感知自适应集成。
- 旧 `prediction.ts`（`adaptive-forecast-v3`）保持不变；V7 引擎通过研究 API 暴露，未替换安全主链路的默认预测。
- 30 种子 × 7 机制（stable/surge/decline/periodic/missing/noisy/regime_shift）× 11 方法，严格滚动起点。
- 结果（`prediction_summary.json`）：
  - 集成平均 MAE 显著低于 persistence/EMA/damped/blend/linear/Kalman/在线 LSTM（Holm 校正 p<0.001）；
  - 但显著高于 ARIMA、Holt-Winters 与旧 adaptive（差 +4.16 / +8.16 / +2.01 MAE）；
  - **不是任何单一机制的最佳方法**：stable/missing/noisy 最佳为在线 LSTM，surge/periodic 为 Holt-Winters，
    decline 为 linear，regime_shift 为 ARIMA；
  - 95% 覆盖率：stable 0.933、surge **0.748**、decline 0.983、periodic 0.982、missing 0.932、noisy 0.933、regime_shift 0.809；
    **surge 低于名义值，不得用于安全告警阈值**；
  - 漂移检测（Page-Hinkley + 误差比）：regime_shift 突增/下降段检测率均 1.0，stable 误报率 0.016；
  - Regime 可接受标签准确率：stable 0.891、surge 0.487、decline 0.953、periodic 0.182、missing 0.833、noisy 0.424、regime_shift 0.885；
    短窗口下周期性/突增分类不稳定，只能作为候选筛选提示。

**2. V7.1 动态规划（已实现）**

- 新增 `planning/strategies.ts`（可配置时间扩展求解器、最大流、容量盲最短路径、受限 MILP 枚举）、
  `planning/congestion.ts`（1 分钟 FIFO 队列 + BPR 行程时间放大 + 出口拥挤服务衰减）、
  `planning/mpc-planner.ts`（滚动时域 MPC）。
- 研究求解器使用 Dijkstra + 势函数；安全主链路的 SPFA 规划器保持不变（既有 199 测试全部通过）。
- 实验：30 种子、容量受压合成场景（初始需求 650–1000/区域 + 2–3 次合成入流），所有策略面对相同入流与执行模型。
- 结果（`planning_summary.json`，均值）：
  - static_mcf：未疏散 613.3、完成时间 19.0、队列人·分钟 51395、校验通过率 1.0；
  - shortest_path：未疏散 1441.6、完成时间 24.0、校验通过率 0；
  - max_flow：未疏散 613.3、完成时间 17.13；
  - milp_restricted：未疏散 613.3、完成时间 11.30、队列 18523（相对 static_mcf 显著更低）；
  - reactive_mcf：未疏散 0、完成时间 8.40、队列 13681；
  - mpc_forecast：未疏散 0、完成时间 8.30、队列 13843；
  - mpc_queue：未疏散 0、完成时间 8.33、队列 13866。
- **负向结果（保留）**：预测与队列反馈相对“仅滚动重规划”没有显著增量收益
  （mpc_queue − reactive：未疏散 0.00，Holm p=1；队列差 +185.7 [−127.0, +498.4]，Holm p=0.49）。
  本模型假设即时响应、未建模调度延迟/预留提前期，因此不能外推为“预测无用”。

**3. V7.2 联合 VoI（已实现）**

- 新增 `backend/src/services/mvp/joint-voi.ts`：区域相关性（间接信息权重）、覆盖重叠冗余折扣、
  预算内顺序选择、跨轮次已选动作记忆；参数来自场景 `investigation.joint`（correlation 0.5、redundancy_penalty 0.6）。
- 公平实验：30 种子 × 40 trial；所有策略共享动作覆盖、观测采样随机数与预算；Oracle 知道真实状态。
- 结果（`joint_voi_summary.json`）：
  - multi：风险降低 0.1655、最坏区域终风险 0.1031、检测准确率 0.7496、成本 0.5798；
  - joint：风险降低 0.1629、最坏区域终风险 0.1024、检测准确率 0.7480、成本 0.5801；
  - 配对：joint − multi benefit −0.0026 [−0.0044, −0.0008]（Holm 显著但效应量 d_z=−0.08）；
    worst-region risk −0.0007 [−0.0012, −0.0002]（同样很小）。
  - **结论：联合 VoI 未在总收益上优于现有多区域 VoI，仅最坏区域风险略低；不得宣称全面更优。**
  - Oracle 检测覆盖 1.0、成本 0.059，说明真实状态可知时仍有很大改进空间（上界，不可实现）。

**4. V7.3 集成与可信边界（已实现部分）**

- 新增只读研究 API：
  - `GET /api/v1/mvp/v70/forecast/:regionId`
  - `GET /api/v1/mvp/v70/joint-investigation?region_id=...`
  - `GET /api/v1/safety/v70/mpc-preview`
  - `GET /api/v1/safety/v70/congestion-preview`
- 观测不可信/缺失时 MPC 与预测预览 fail closed；带预测到达的 MPC 步骤标记为条件投影，
  只有对应当前观测的第一步执行独立校验。
- 新增测试：`forecast-advanced.test.ts`、`planning-v70.test.ts`、`joint-voi.test.ts`、`v70-api.test.ts`。
- 修复 Windows 检出换行符导致的证据字节不一致：`.gitattributes` 增加 `evaluation/** -text`，
  证据文件按仓库字节恢复；V6.5 证据校验测试恢复通过。
- 验证（本机，2026-11-09）：后端 **201/201**、前端 **17/17**；`npm run build`、
  `npm run demo`（安全三场景）、`npm run demo:mvp`（MVP 三场景）全部通过；
  `verify:evidence` **134/134**、冻结根清单 **46/46**（校验不再改写冻结文件）。

**仍为外部阻塞**

- 真实场馆时序、标定人群速度/出口服务率、真实入流与调度延迟；
- AgentArts 真实租户/凭证/平台 Trace；
- 昇腾 NPU/CANN 实机；
- Docker daemon 与真实 CI 运行环境；
- 专业安全评审与真实演练。

**V7 当前定位：研究原型 + 可复现合成实验；不是 Production Ready，也不是真实场馆效果验证。**

### 2026-11-09：V7.1 研究验证与 Shadow Mode 工程准备

本轮在 V7.0 基础上完成滚动重规划机理、预测区间突破、事件触发/路线稳定性、Shadow Mode 与红队审计；
未改写 V6.1/V6.2/V6.4/V6.5/V7.0 冻结证据。

**最终证据运行：** `evaluation/v71/v71-final-20261109T211702/`
（复现：`npm run benchmark:v71`；包含预测区间与滚动重规划两组 JSON、README、独立清单与根 `MANIFEST.json`）。
详细材料：[V7.1 实施报告](V7_1_IMPLEMENTATION_REPORT.md)、[V7.1 算法对照实验报告](V7_1_EXPERIMENT_REPORT.md)、
[Shadow Mode 说明](V7_SHADOW_MODE.md)、[V7.1 独立审计](../V7.1_INDEPENDENT_AUDIT.md)。

**1. 滚动重规划机理（30 种子 × 5 场景 × 9 策略）**

| 策略 | 未疏散 | 完成时间 | 队列人·分钟 | 切换人数 | 重规划 | 求解(ms) |
| --- | --- | --- | --- | --- | --- | --- |
| A static_mcf | 682.8 | 18.99 | 51586 | 0 | 0 | 0.49 |
| B periodic legacy | 0 | 13.88 | 43383 | 754 | 7.33 | 1.28 |
| C event legacy | 0 | 13.75 | 42641 | 763 | 4.75 | 1.00 |
| D MPC no forecast | 0 | 8.81 | 14373 | 4390 | 5.03 | 1.80 |
| E MPC forecast | 0 | 8.77 | 14291 | 4731 | 5.05 | 1.89 |
| F MPC queue | 0 | 8.83 | 14401 | 4410 | 5.05 | 1.76 |
| G full | 0 | 8.81 | 14322 | 4745 | 5.06 | 1.81 |
| H full_stable | 0 | 8.97 | 14639 | 4960 | 5.12 | 3.13 |
| I event_full | 0 | 10.29 | 23123 | 4701 | 5.00 | 1.78 |

- **滚动重规划是主要收益来源**：B vs A 未疏散 −682.8 [−715.8, −649.9]，完成时间 −5.11 [−5.29, −4.94]；
- V7 MPC 进一步把完成时间降到 8.81，但切换人数约为 legacy 的 5.8 倍；
- 预测/队列反馈**无显著增量**：G vs F 完成时间 −0.027 [−0.068, 0.015]；G vs E +0.033 [−0.001, 0.068]；
- 事件触发对 legacy 有效（重规划 −2.57，求解 −0.28ms，完成时间 −0.13）；对 V7 有害（I 10.29 vs G 8.81）；
- 路线稳定启发式未降低切换（H 4960 vs G 4745）且增加求解成本，保留为负结果。

**2. 预测区间突破（30 种子 × 7 机制）**

| 机制 | v70 95% | ACI 95% | ACI+变点 95% | 宽度 | 门控失败率 |
| --- | --- | --- | --- | --- | --- |
| surge | 0.7484 | 0.8140 | **0.8462** | 442.58 | 0.8914 |
| regime_shift | 0.8086 | 0.6527 | **0.9065** | 556.32 | 0.8591 |
| periodic | 0.9817 | 0.8333 | 0.8333 | 368.57 | 1.0000 |

- 整体 95% 覆盖差 0.0000 [−0.0119, 0.0119]（Holm 不显著）；宽度 +7.43、门控失败率 +0.2278（显著）；
- 结论：改善最困难机制的尾部覆盖，但牺牲 periodic 覆盖与宽度，并触发更保守门控；**混合结果，不得宣称全面改善**。

**3. Shadow Mode（默认关闭）**

- 新增 `v7-adapter.ts` 与 `decision-service` 集成；
- `V7_SHADOW_MODE=1` 才启用；`V7_SHADOW_MAX_SOLVE_MS` 控制预算；
- 统一快照（版本/需求/可用网络/SHA-256）、双方案独立 Validator、执行投影、超时/异常/校验失败回退；
- V7 方案永不发布；legacy 方案与四态不受影响；审计 stage `shadow_comparison`；
- 只读 API：`GET /api/v1/safety/v70/shadow`；
- 启用前验收清单见 [`V7_SHADOW_MODE.md`](V7_SHADOW_MODE.md)；当前未启用。

**4. 红队与修复**

- 修复事件触发被人数下降误触发、空窗口强制重规划、conformal 初始方案在 surge 失效、Shadow 预算回退；
- 新增回归：`conformal.test.ts`（8）、`shadow-mode.test.ts`（4）、`v71-hardening.test.ts`（5）、Shadow API 用例；
- 退出/通道故障、双向压力、多区域突增、NaN/异常预测输入、过期观测均覆盖；
- 公开数据集许可核验见 [`DATASET_CANDIDATES_V71.md`](DATASET_CANDIDATES_V71.md)；无公开疏散决策标签。

**5. 验证（本机，2026-11-09）**

- 后端 **219/219**、前端 **17/17**；
- `npm run build`、`npm run demo`（安全三场景）、`npm run demo:mvp`（MVP 三场景）通过；
- `verify:evidence` **134/134**、冻结清单 **46/46**（默认不写回）。

**仍为外部阻塞**

真实场馆时序与标定、AgentArts 真实租户/Trace、昇腾实机、Docker/CI、专业安全评审与真实演练；
Shadow Mode 未启用，V7 方案未发布。

**V7.1 定位：Research Prototype + Reproducible Synthetic Evidence + Shadow ready-for-review (disabled)。**

### 2026-11-10：V7.2 路线稳定性、场馆标定与可信集成准备

本轮在 V7.1 基础上完成路线稳定性机制、承诺式求解、双向容量修正、场馆标定流水线、
Shadow 回放压力与华为生态状态核验；未改写 V6.1/V6.2/V6.4/V6.5/V7.0/V7.1 冻结证据。

**最终证据运行：** `evaluation/v72/v72-final-20261110T014910/`
（复现：`npm run benchmark:v72`；包含 stability/calibration/shadow/huawei 四组证据、根 `MANIFEST.json` 与 `V72_SUMMARY.md`）。
详细材料：[V7.2 实施报告](V7_2_IMPLEMENTATION_REPORT.md)、[V7.2 算法对照实验报告](V7_2_EXPERIMENT_REPORT.md)、
[V7.2 红队报告](V7_2_RED_TEAM_REPORT.md)、[V7.2 独立审计](../V7.2_INDEPENDENT_AUDIT.md)、
[场馆标定说明](VENUE_CALIBRATION_V72.md)。

**1. 路线稳定性 A-F（30 种子 × 6 场景 × 6 策略）**

| 策略 | 未疏散 | 完成时间 | 队列人·分钟 | 最大密度 | 切换人数 | 求解(ms) |
| --- | --- | --- | --- | --- | --- | --- |
| A legacy_static | 784.9 | 19.00 | 57772.6 | 1.963 | 0 | 0.6 |
| B mpc_standard | 0 | 9.89 | 19481.7 | 2.696 | 5261.8 | 19.2 |
| C mpc_hysteresis | 0 | 9.94 | 20824.1 | 2.769 | 4268.3 | 39.7 |
| D mpc_switch_penalty | 0 | 10.34 | 22103.1 | 2.776 | 3334.3 | 40.3 |
| E mpc_commitment | 0 | 10.41 | 22209.2 | 2.776 | 3334.7 | 40.3 |
| F mpc_adaptive | 0 | 10.41 | 22209.2 | 2.776 | 3334.7 | 40.0 |

> 求解耗时为单机测量，存在 ±1–2ms 波动；切换/完成时间/队列为确定性仿真指标。

- C vs B：切换 −993.5 [−1227.4, −759.7]，完成时间 +0.05 [0.0005, 0.0995]；
- D/E/F vs B：切换约 −1927 [−2193, −1662]，完成时间 +0.45–0.51；
- **稳定性不是免费的**：队列 +1.3k–2.7k 人·分钟，最大密度 +0.07–0.08；求解耗时约翻倍；
- 惩罚与承诺在当前参数下结果几乎相同，不能宣称两者独立优于对方；自适应未体现混合优势（负结果保留）。

**2. 运行中故障与紧急覆盖**

- `midrun_exit_failure`：legacy 静态方案平均 1.13 条路线在故障后仍使用故障出口；
- 所有 MPC 策略故障后使用故障出口路线为 0；承诺策略记录紧急覆盖并立即改派；
- 未疏散保持 0。

**3. 双向容量修正（P0）**

- 求解器原先让双向通道两方向各得全额容量，与执行/校验口径不一致；
- 改为按需求比例共享并计入已承诺流量（最多 8 轮），最终逐分钟容量复核；
- V7.1 冻结证据不重算、不回写；V7.2 绝对数字更保守。

**4. 场馆标定流水线**

- `VenueProfile` + 校验 + 应用变更清单 + 版本追踪；
- 合成档案不得冒充实测/标定；`calibrated` 需 ≥5 样本与 CI；
- 参数估计（服务率/步行速度）在样本不足时降级为 `estimated`；
- 相机计数适配器拒绝离线/过期/未来时间戳/低置信度；
- 当前只有合成档案与合成样本，未做真实标定。

**5. Shadow 回放压力（240 次）**

- normal：30/40 `v7_eligible_for_review`，10/40 `v7_validation_failed`；
- solver_error/validation_failure/budget_zero：全部回退 legacy；
- stale_observation：两套校验均失败，不发布；
- snapshot_tamper：40/40 `legacy_snapshot_mismatch`；
- 确定性 0 不一致；V7 从未发布；Shadow 默认关闭、未启用。

**6. 华为生态**

- AgentArts：未配置真实租户/凭证；本地官方契约 stub 验证会话头一致、trace 区分、SSE 决策解析；
- Ascend：无 `npu-smi`/`atc`；新增 ONNX 参考模型导出与 CPU 基准（p50≈0.015ms，数值一致），
  给出 ATC 模板；**无 NPU/OM 实机证据**。

**7. 红队与修复**

- 修复双向容量超限、承诺候选超容量、预测 NaN/Infinity、相机离线/未来时间戳；
- 新增 `v72-stability`（6）、`v72-calibration`（8）、`v72-shadow-stress`（4）、`v72-redteam`（5）测试；
- 全量后端 **242/242**、前端 **17/17**。

**8. 验证（本机，2026-11-10）**

- `npm run build`、`npm run demo`、`npm run demo:mvp` 通过；
- `npm run benchmark:v72` 四组证据、根清单；
- `verify:evidence` 含 V7.2 根清单哈希/文件数/类别检查；
- 冻结证据默认不写回。

**仍为外部阻塞**

真实场馆几何/容量/时序与摄像机标定、AgentArts 真实租户/Trace、昇腾 NPU/CANN/atc、
Docker/CI 实跑、专业安全评审与真实演练；Shadow Mode 未启用，V7 方案未发布。

**V7.2 定位：Research Prototype + Reproducible Synthetic Evidence + Shadow ready-for-review (disabled)。**

**版本冻结（2026-11-10）：** 项目版本 `v7.2.0-research.1`（根目录 `VERSION`）；
冻结清单 `evaluation/v72/freeze_v72.json`，逐文件哈希 `evaluation/v72/BASELINE_SHA256`，
证据哈希 `evaluation/v72/SHA256SUMS`；校验：`npm run freeze:verify --prefix backend`。
冻结范围为源码/测试/脚本/依赖锁/场景与场馆数据/V7.1 与 V7.2 最终证据/核心文档/CI；不含 `LATEST` 指针与冻结产物自身。
冻结后任何改动必须提升版本号并重新生成清单，不得改写冻结运行目录。

### 2026-11-10：V7.3 真实世界导入、运营验证与部署准备

**最终证据：** `evaluation/v73/v73-final-20261110T101711/`（`npm run benchmark:v73`）。
**版本：** `v7.3.0-research.1`；V7.2 基线仍由 `evaluation/v72/baseline_snapshot/` 固定。
报告：[实施](V7_3_IMPLEMENTATION_REPORT.md)、[实验](V7_3_EXPERIMENT_REPORT.md)、
[红队](V7_3_RED_TEAM_REPORT.md)、[部署](V7_3_DEPLOYMENT_REPORT.md)、[演示方案](V7_3_DEMO_PLAN.md)。

**1. 基线审计**

- 299/299 冻结文件独立复核；篡改检测/恢复/CRLF/UTF-8/只读检查通过；
- 基线快照 `evaluation/v72/baseline_snapshot/`；原始冻结字节未改写；
- 详见 `docs/V72_FREEZE_INDEPENDENT_AUDIT.md`。

**2. 自适应稳定性（30 种子 × 8 场景 × 6 策略）**

| 策略 | 未疏散 | 完成时间 | 队列 | 密度 | 切换 | 振荡 | 安全违规 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 标准 MPC | 16.47 | 9.92 | 20030 | 2.145 | 3820.8 | 571.9 | 0.054 |
| 迟滞 | 3.79 | 10.08 | 22651 | 2.441 | 2270.7 | 274.4 | 0.013 |
| 切换惩罚 | 0 | 10.53 | 23610 | 2.441 | 1563.0 | 133.4 | 0 |
| 承诺 | 0 | 10.59 | 23715 | 2.441 | 1561.1 | 133.4 | 0 |
| 自适应 V7.3 | 0 | 10.88 | 23999 | 2.441 | 1369.0 | 93.4 | 0 |

- F vs B：切换 −2451.7 [−2646.6, −2256.9]，振荡 −478.5 [−550.2, −406.8]，
  未疏散 −16.47，安全违规 −0.054；完成时间 +0.96、队列 +3968、密度 +0.296（均 Holm 显著）；
- 动态容量场景收益缩小（3072.9 vs 3226.0），保留为混合结果。

**3. 导入与标定**

- JSON 场景拓扑校验、CSV replay/live、视频计数、公开/授权适配器、方向性容量、场馆约束；
- CSV 非法时间戳/超大计数/无许可/无授权均拒绝；无真实数据。

**4. Shadow 运营（80 次回放）**

- 确定性 0 不一致；过期快照 10/10 回退；冲突观测 10/10 检测并 fail-closed；
- 历史回放/传感器故障/突增/封控/出口故障/并发事件均结构化记录；V7 从未发布。

**5. AgentArts / Ascend**

- AgentArts `not_configured`；本地 stub 会话头/SSE/决策通过；重试复用幂等键；
- 无 npu-smi/atc/CANN；ONNX checker valid，CPU p50≈0.011ms；OM 未执行。

**6. 验证**

- 后端 273/273、前端 17/17；构建/两个 demo 通过；
- `verify:evidence` 156/156；V7.2 基线快照校验通过。

**仍为外部阻塞**：真实场馆/摄像机/授权数据、AgentArts 租户、昇腾 NPU/CANN/OM、
Docker/CI、第三方安全评审与演练。

### 2026-11-10：V7.4 证据驱动优化与竞赛交付

**最终证据：** `evaluation/v74/v74-final-20261110T105851/`（31 文件，含根 `MANIFEST.json`）。
**版本：** `v7.4.0-research.1`；V7.2/V7.3 证据未改写。
报告：[实施](V74_IMPLEMENTATION_REPORT.md)、[实验](V74_EXPERIMENT_REPORT.md)、
[独立审计](V74_INDEPENDENT_AUDIT.md)、[最终交付](V74_FINAL_DELIVERY.md)、
[竞赛差距](COMPETITION_GAP_AUDIT.md)。

**1. 稳定性—效率 Pareto（30 种子 × 8 场景 × 6 策略，n=240 配对）**

| 策略 | 未疏散 | 完成时间 | 队列 | 切换 | 振荡 | 安全违规 |
| --- | --- | --- | --- | --- | --- | --- |
| 标准 MPC | 16.47 | 9.92 | 20030 | 3820.8 | 571.9 | 0.054 |
| 自适应 V7.3 | 0 | 10.88 | 23999 | 1369.0 | 93.4 | 0 |
| 风险敏感惩罚 | 0 | 10.88 | 23999 | 1369.0 | 93.4 | 0 |
| 紧急释放 | 2.87 | 10.33 | 20454 | 3497.9 | 467.1 | 0.008 |
| Pareto 门控 | 3.81 | 10.49 | 20892 | 1837.7 | 136.1 | 0.013 |

- Pareto 门控：切换 −1983.1 [−2168.5, −1797.7]，完成 +0.575 [0.487, 0.663]，
  队列 +861.9 [742.3, 981.5]（Holm p<0.05）；
- 严格 0/0 门控拒绝全部候选 → **零代价稳定性不成立**；
- 风险敏感惩罚与 V7.3 逐样本相同 → **NOT_SUPPORTED（负结果）**；
- 动态容量下所有 MPC 变体容量违规 0；静态规划 6.43 次/场景。

**2. 检测与标定**

- CUSUM+spike 对 surge/regime 检测率 100%/100%，3σ 76.7%/73.3%；中位延迟 5/7 步；
- 稳定段误报率均约 33% 种子；noisy 机制两者均 0；
- 时钟偏移 90s 被拒、110s 缺失被检出、可靠性代理 0.3447/0.14、动态容量计划校验通过。

**3. 生产与平台**

- API 契约 3/3；本地状态端点 100 次/并发 10，p95 7.32ms；浏览器 E2E 通过；
- Docker daemon 不可用 → **BLOCKED**，未构建；
- AgentArts 真实平台 `not_configured`（仅 stub）；Ascend 无 NPU/CANN，ONNX CPU p50 0.0112ms，OM 未执行。

**4. 验证**

- 后端 283/283、前端 17/17；构建/两个 demo 通过；
- `verify:evidence` 166/166；V7.2 基线快照 299 文件通过。

**仍为外部阻塞**：真实场馆/摄像机/授权数据、AgentArts 租户、昇腾 NPU/CANN/OM、
Docker daemon/CI 实跑、第三方安全评审与演练。

### 2026-11-10：V7.5 风险自适应智能疏散（检测、承诺、状态机、多目标、融合）

**最终证据：** `evaluation/v75/v75-final-20261110/`（33 个根文件，含根 `MANIFEST.json`、`V75_SUMMARY.md` 与 `browser_e2e.json`；逐文件 SHA-256 复核 0 不一致）。
**版本：** `v7.5.0-research.1`；V7.2/V7.3/V7.4 冻结证据未改写，V7.2 基线快照 299 文件复核通过。
报告：[实施](V75_IMPLEMENTATION_REPORT.md)、[实验](V75_EXPERIMENT_REPORT.md)、
[独立审计](V75_INDEPENDENT_AUDIT.md)、[最终交付](V75_FINAL_DELIVERY.md)。

**1. Track A 低误报检测（30 种子 × 7 机制 × 7 检测器）**

| 检测器 | 召回 | 精确率 | F1 | 无变化误报率 | 误报/100 步 |
| --- | --- | --- | --- | --- | --- |
| 3σ | 1.0000 | 0.8276 | 0.9057 | 0.2778 | 0.7460 |
| CUSUM | 1.0000 | 0.8054 | 0.8922 | 0.3222 | 3.0556 |
| 自适应 CUSUM | 1.0000 | 0.7947 | 0.8856 | 0.3444 | 0.5079 |
| SPRT | 1.0000 | 0.7792 | 0.8759 | 0.3778 | 0.7143 |
| 可靠性双阈值 | **1.0000** | **1.0000** | **1.0000** | **0.0000** | **0.0000** |

- 代价：surge/missing/delayed 平均延迟 1.17/1.97/2.07 步，基线约 0.1–0.7 步；
- 消融：`persist=1` 重新引入 stable 0.1667 / noisy 0.0333 误报；关闭多传感器确认在 conflicting 误报率 0.20；
- 合成序列；不得表述为真实预警精度。

**2. Track B 承诺与稳定性（30 种子 × 8 场景 × 10 策略，n=240）**

| 策略 | 未疏散 | 完成 | 队列 | 切换 | 振荡 | 安全违规 |
| --- | --- | --- | --- | --- | --- | --- |
| 标准 MPC | 16.47 | 9.9167 | 20030 | 3820.8 | 571.9 | 0.0542 |
| 全局承诺 | 0 | 10.5917 | 23714 | 1561.1 | 133.4 | 0 |
| 自适应 V7.3 | 0 | 10.8792 | 23999 | 1369.0 | 93.4 | 0 |
| 区域选择性 | 0 | 10.9750 | 23905 | 1623.7 | 92.3 | 0 |
| 风险自适应 | 2.87 | 10.5792 | 21214 | 3100.7 | 345.7 | 0.0083 |
| 容量感知 | 13.74 | 10.1125 | 20004 | 3757.6 | 524.1 | 0.0458 |
| 紧急释放+恢复 | 0 | 10.5917 | 22820 | 2214.4 | 252.9 | 0 |

- 全局承诺 vs 标准：切换 −2259.6 [−2457.4, −2061.8]，完成 +0.675 min，队列 +3684；
- **负结果**：区域选择性承诺切换高于全局承诺/自适应；容量感知承诺切换与标准无显著差异（p_holm=0.075）且引入未疏散；
- 紧急释放+恢复在零未疏散下把切换降到 2214、队列降到 22820，是折中而非全面最优。

**3. Track C 紧急状态机**

- NORMAL → RISK_WARNING → EMERGENCY_OVERRIDE → RECOVERY → NORMAL，含迟滞、持续性、最短驻留、承诺失效与恢复校验；
- 紧急释放/恢复策略平均 0.446 个状态机事件/运行；29/240 次运行记录到 0 控制步响应（仿真口径，不是实时保证）；
- 恢复必须 `planValidated=true`；过期/冲突观测 `publishable=false`。

**4. Track D 多目标（30 × 8 × 14）**

- 240 个实例中 238 个存在 Pareto 权衡，平均前沿 8.454；
- 严格 0 未疏散 + 完成 ≤min+0.75 + 队列 ≤min+1500 的约束选择仍退回无承诺（139/240）；
- 稳定性优先膝点切换 1206.6、队列 24183；效率优先膝点切换 3704.7、队列 20135；
- 膝点为离线分析上界，不是在线部署算法。

**5. Track E 多传感器融合（30 × 9 条件 × 5 方法）**

- 融合管线：严格条件（冲突/时钟偏移）unsafe fuse 率 0，冲突/偏移 fail-closed 率 1.0，过期拒绝 1200、重复拒绝 3600；
- 决策准确率 0.9719 vs 基线 0.7744；可用率 0.7497（基线 0.9967），良性 false fail-close 4.21%；
- 点估计 MAE 5.538，与 reliability_weighted 同级；median 4.677 更低但会在冲突条件静默输出；
- 偏置条件管线 MAE 13.33，说明持续偏置不是冲突，融合无法消除。

**6. 验证（本机，2026-11-10）**

- 后端 **317/317**、前端 **17/17**；`npm run typecheck`、`npm run build`、安全/MVP demo 通过；
- `verify:evidence` **178/178**（新增 V7.5 根清单/哈希/类别检查）；
- V7.2 基线快照 **299 文件**通过；V7.3/V7.4 证据未改写；
- 浏览器 E2E 通过（登录 → 指挥中心 → 前端代理 API），写入最终证据目录；
- Docker daemon 不可用 → **BLOCKED**；AgentArts `not_configured`（仅 stub）；Ascend 无 `npu-smi`/`atc`，ONNX CPU p50 0.0106ms，OM 未执行。

**仍为外部阻塞**：真实场馆/摄像机/授权数据、AgentArts 租户与平台 Trace、昇腾 NPU/CANN/OM、
Docker daemon/CI 实跑、第三方安全评审与真实演练。

**V7.5 定位：Research Prototype + Reproducible Synthetic Evidence；不是 Production Ready，也不是真实疏散效果验证。**

### 2026-11-14：V7.6 演示层与参赛提交包

- 默认场景为 `data/scenarios/hankou-mvp.json`（44 区域，合成/估算）；场景覆盖层、合成档案与迁移后的脚本已纳入测试。
- 新增「系统仿真」面板与 9 步时间轴：合成观测写入 → 重算 → 四态 → 事件 → Agent → 人工审批/反馈 → 复核补采；观测显式标记 `simulation` / `sim-live`，不伪装真实数据，仿真本身不审批、不派发。
- 修复复核补采语义：只补采过期且可信的 `sim-live` 观测，保留现场反馈、低置信与其他真实 provider；新增回归测试。
- 验证（本机）：后端 **334/334**、前端 **17/17**；根 `npm test`、`npm run build`、后端 typecheck 通过；`verify:evidence` **178/178**；V7.2 基线快照 **299 文件**通过。
- 新增提交包模板 [`SUBMISSION_PACKAGE.md`](SUBMISSION_PACKAGE.md) 与 `submission/VERIFICATION.md`；本轮改动已提交（2026-11-14），未打标签。
- 已生成 `submission/SkyGuard-submission-20261114/` 与同名 zip（约 31 MB / 8.7 MB，462 个文件）；包内后端 **334/334**、前端 **17/17**、`npm run build` 通过（临时目录 + 已验证依赖，不随包分发）。
- 提交包只保留后端证据测试与界面读取所需的最小 `evaluation/` 最终 run；开发默认口令与开发 JWT 密钥在包内已脱敏，包内不含 `.env`、`admin_config.json`、`node_modules`、审计日志或未授权图片。
- 仍未验证：AgentArts 真实租户与 Trace、昇腾 NPU/CANN/OM、无人机、真实场馆/摄像机/授权数据、Docker/CI、第三方安全评审与真实演练。

### 2026-11-22：预案工作台 P1（活动参数 / 排序矩阵 / 拒绝建议）

- 活动参数表单：新增必填「预计人数」（默认 30000）；推演时限默认 20 分钟并参与求解；
  情景名称改为按勾选闸口/区域自动生成且只读。
- `POST /api/v1/safety/plan/simulate` 新增：
  - `estimated_persons`：按各启用区域 `holding_capacity_persons` 比例分摊，
    最大余数法保证合计精确等于请求值；
  - `horizon_minutes`：覆盖克隆场景的规划时域并参与求解；
  - `opened_exits`、`corridor_capacity_multiplier`：用于「开放备用闸口」与「单向管制 ×1.4」建议；
  - `applied` 如实回显以上字段；仍只使用临时实例，不污染当前状态、版本与审计。
- 情景矩阵：8 格按展示优先级排序（安全拒绝 → 未通过校验 → 常态运行 → 事件重构），
  每格都必须能由左侧表单勾选得到；排序不改变四态判定优先级
  （DEGRADED > REJECT > REROUTE > NORMAL）。
- 固定极端假设不再混入矩阵：独立的「压力测试」区块位于矩阵下方，使用左侧内边距隔离，
  只读展示「超载 2 倍容量」与「全部出口封锁」两卡；两卡只提供「重算」，不提供
  「应用建议」，也不作为当前活动参数的推演结论。
- 第五轮修正（2026-11-22）：
  - 删除 `capacity_multiplier_of_base` 与硬编码「全部出口失效」矩阵行，`rg` 零结果；
  - 超载压力测试需求取「当前输入 ×2」与「当前开放出口粗算容量 ×2」的较大者，
    卡片明示两个来源；默认 30,000 人 / 20 分钟下实际请求 321,600 人，
    直接调用 `POST /plan/simulate` 实测返回 `REJECT`（168,840/321,600，
    `unresolved_demand`），避免把低于容量的输入误标为超载；
  - 矩阵标题固定为「8 个情景 · 对应当前活动参数的后端实时推演」，
    表头下新增范围说明，明确只有「全部正常」一行与左侧勾选完全一致；
  - 地图新增折叠式 8 类图例、左下角 HTML 贴线标注卡、面板模式徽章；
    `resolveRouteDisplayMode` 作为唯一判定入口，缩放/拖拽后标注仍固定；
  - 1366 宽布局中间列改为 `minmax(560px, 1fr)`，规则表四列可见；
    P1 顶部只读说明改为 accent 色可点击 summary。
- 验证（本机，2026-11-22）：后端 **343/343**、前端 **39/39**；`npm run build`、
  `npm run demo`（3/3）、`npm run demo:mvp`（3/3）通过。矩阵 8 个默认情景
  （30000 人 / 20 分钟）全部可由左侧表单复现；固定压力测试另行验证拒绝路径。

### 2026-11-22：P2 三时段分工 · 无人机任务卡 · 视频回放搬入 · 演示注入（第六轮）

- 新增只读接口 `GET /api/v1/safety/uav`（紧跟 `/scenario`，不加写鉴权）：
  - `units` 原样来自 `venue.uav_units`，每个单元恰好 5 键 `id/name/status/source/verified`；
  - `sorties` 固定 `[]`（后端无航次数据，卡片显示「无在执行航次」）；
  - `rules` 返回 `RULE_STAIR_CROWD_CONTROL`；缺失时返回全部规则，保证 `rules[0]` 存在；
  - `dispatch_policy` 事件驱动、3 个触发条件、`continuous_video=false`；
  - `observation.max_age_seconds` 来自场景配置，`last_valid_at` 来自安全状态。
- 新增 `backend/tests/safety/uav.test.ts` 4 例：严格 5 键、规则、空航次、策略与新鲜度字段。
- P2 `/live` 三时段重排：
  - 入场：左 `DutyTable`，中 `UavMissionCard` + `DroneFeed`，右 `VerdictCard` + `DecisionPipeline`；
  - 活动进行：左 `OccupancyGrid`，中 `PerceptionReplayPanel` + `ThresholdCard`，
    右 `VerdictCard` + `DecisionPipeline`；
  - 散场：左 `OccupancyGrid`，中 `NetworkMap` + `UavMissionCard`，
    右 `VerdictCard` + `ExitOperations`；
  - 删除 `OfflineMonitor`；`PerceptionReplayPanel` 从 `/legacy` 移入 P2（`/replay` 保留复用），
    四个徽章与免责说明原文保留，仅新增可选 `hideOwnHeader`。
- `UavMissionCard` 显示机队、单元（`verified=false` 显示「未标定」）、当前航次、出动策略、
  数据新鲜度（实时秒数；有效/过期/无记录三态）与适用规则；不展示目标区域、起飞时刻、
  留空时长或任何视频画面。
- `DemoInjectButton` 默认折叠，复用已有 `safetyApi.simulate()`；目标区域与 75/85/90/95%
  占用率下拉；「清除注入」写回 `scenario.simulation_baseline`（44 个区域）。
- 实测联动（本机 API；临时脚本已删除）：
  - 清除基线：`NORMAL`，44 条观测，`plan=feasible`，建议疏散区域 0；
  - 注入 `R_GATE_01_PLAZA` 90%（6,075 / 6,750 人）：`NORMAL`，建议疏散区域 0 → 1；
  - 90% 仍在区域容量内，规划仍可行，因此四态**未变化**；不通过伪造超容量数据制造 REJECT；
  - 全出口封锁 `POST /plan/simulate`：`REJECT`、`infeasible`、`valid=false`，
    原因为 `unresolved_demand`；`resolveRouteDisplayMode` 在 REJECT 下不绘制绿色路线；
  - 若初始无基线观测，系统为 `DEGRADED`；点注入后因其它区域仍无有效观测而保持
    `DEGRADED`，按钮提示「其它区域观测已过期…这是设计行为」。
- 验证（本机，2026-11-22）：后端 **347/347**（新增 4 例）、前端 **39/39**（含
  `PerceptionReplayPanel.test.tsx` 7 例）；`npm run build`、`npm run demo`（3/3）、
  `npm run demo:mvp`（3/3）通过。

### 2026-11-22：修好注入数据 · 密度驱动路线 · 前端收尾（第八轮）

- `DemoInjectButton` 改为两段式，解决「只注入 1 个区域仍为 DEGRADED、散场路线不显示」：
  - 铺底：把 `scenario.simulation_baseline` 的全部 44 个区域原样写入；
  - 加压：目标区域改成 `holding_capacity_persons × 占用率`（70/80/85/90/95/100%）；
  - 「铺底 + 加压」是两次串行 `POST /safety/observations/simulate`，第二次仍带 44 个区域；
  - 「只铺底」一次写 baseline；「清除全部观测」因无 reset 接口而禁用并说明原因；
  - 「保持新鲜」每 45 秒重放最近一次成功注入（含加压值），组件卸载清理 interval；
  - 结果从 `GET /safety/status` 回读 `state.state` 与 `plan.routes.length`，不再自行推算；
  - `NORMAL + 路线 > 0` / `REJECT` / `DEGRADED` / 其它四态均有解释文案。
- `LivePage.refresh()` 改用 `Promise.allSettled`，逐接口独立赋值；只有 `status` 与
  `dashboard` 同时失败才显示全局错误横幅，`/safety/uav` 等单接口失败不再导致整页空白。
- P2「活动进行」移除 `PerceptionReplayPanel`，新增 `PerceptionSourceCard`：
  - 实时视频固定「未接入」；无人机可用数取 `uav.units[].status`；
  - 「规划是否依赖视频？」固定「否」，并说明观测驱动的全链路；
  - 最近有效观测按 `last_valid_observation_at` 与 90 秒上限逐秒计算三态；
  - 接入方式原文展示 `POST /api/v1/safety/observations`。
- `MapLineAnnotations` 修正无路线文案：`DEGRADED` 显示「感知降级…跳过规划」，
  `REJECT` 显示「安全拒绝」，其它为「当前无可展示路线」。
- 删除运行数据集 `data/perception/citystreet-display/`（3 个文件）：
  - 默认 `GET /api/v1/perception/displays` 返回 `200 {"displays":[]}`；
  - `GET /api/v1/perception/displays/citystreet-display` 返回 `404 DISPLAY_NOT_FOUND`，不是 500；
  - 同一份字节仅保留在 `backend/tests/fixtures/perception/citystreet-display/` 作为
    既有后端契约测试的测试夹具，生产默认数据根不再包含该包；
  - `/replay` 面板在包缺失时明确显示「不可用」，不回退到合成数据；`/legacy` 不白屏。
- 实测（本机，2026-11-22；独立 `DATA_ROOT` + 临时状态）：
  - 初始：`DEGRADED`，0 条观测；
  - 只铺底：`NORMAL`，44 条观测，`feasible`，84 条路线，`valid=true`；
  - 铺底 + 加压 `R_GATE_01_PLAZA` 85%＝5,738 人：`NORMAL`，44 条观测，
    `feasible`，94 条路线，`valid=true`；密度变化确实改变了路线数；
  - 浏览器 `/live` 散场时段：标注卡 `validated，94 条路线`，结果行
    `③ 结果：四态 NORMAL · 路线 94 条`，可见绿色实线；
  - 浏览器 `/legacy`：正文 18,939 字符，无 `pageerror`；
  - 浏览器 `/replay`：展示包缺失时面板显示不可用。
- 验证（本机，2026-11-22）：后端 **347/347**、前端 **47/47**（新增 3 个注入回归、
  3 个地图文案、2 个数据源卡用例）；前端与后端 `npm run build` 通过。

### 2026-11-22：恢复 CityStreet 展示包 · P3 感知算法验证（第十轮）

- `data/perception/citystreet-display/` 三个文件已恢复；`citystreet_display.json` 1,609,905 B，
  SHA-256 `91f9ed979930bae44e79d25ae521eddcaf6af38d94a782fa5b4b60043d8151b4`，
  与 `PROVENANCE.json` 登记一致。`backend/tests/fixtures/` 中的测试夹具继续独立保留。
- 新增 `frontend/src/pages/replay/PerceptionVerificationPanel.tsx/.css` 与
  `perceptionBenchmark.ts`，位于 `/replay` 的 `.replay-layout` 之后、`replay-notice` 之前：
  - 左列板端数字全部由 `PERCEPTION_BENCHMARK` 渲染：8 帧、P50 762 ms、P95 815 ms、
    1.30 fps、250 ms/帧、13 区、37.85 MB / 20.48 MB、42 对、IoU 0.903、31 / 1 / 18；
  - 中列复用 `PerceptionReplayPanel packageId="citystreet-display"`，未修改其播放、渲染、
    统计逻辑；包缺失时由外层显示指定降级文案；
  - 右列数据来源、数据性质、4 条已知误差、3 条「不得用于」与 PROVENANCE 语义一致；
  - P2 现场总览未改动，`PerceptionSourceCard` 的「实时视频源」仍为「未接入」。
- 实测（本机，2026-11-22）：
  - `GET /api/v1/perception/displays` → 200，1 个包 `citystreet-display`；
  - `GET /api/v1/perception/displays/citystreet-display` → 200，13 zones / 60 frames /
    `license_status=UNVERIFIED` / `ground_truth_available=false`；
  - `GET /api/v1/perception/displays/citystreet-display/frames?limit=240` → 200，60 帧、未截断；
  - Playwright `/replay`：区块存在，标题与警示条原文渲染，回放面板挂载，点击播放帧号
    2280 → 2283，无 pageerror。
- 验证：后端 **347/347**、前端 **49/49**（新增 2 例 P3 验证）；前后端 `npm run build` 通过。
- 边界：仍为公开数据集派生数据显示，无真值、许可 UNVERIFIED、近似配准；
  不得表述为汉口江滩实时画面、真实测绘或人数准确率。

### 2026-11-27：P1/P2 大幅减负 · 修复矩阵人数与闸口建议两个 bug（第十三轮）

- P1 `/plan`（纯前端）：
  - 删除左侧 4 个 `plan-scenario` 勾选区块（正常基线 / 闸口失效 / 区域封控 / 逆流管制）
    与「生成预案」按钮，连带清理 `selectedExits` / `selectedRegions` / `expanded` /
    `busy` / `runSelected` / `buildScenarioName` 与 `exitGroups` 依赖；
  - 左列只保留：预计人数（含回显）、推演时限、情景来源静态说明（「8 个固定情景」）、
    `.plan-data-note`、`.plan-capacity-note`（两个一键按钮保留）；
  - 面板标题改为「活动参数」，右上角显示「预计 N 人 · H 分钟」；
  - 中间列顺序：决策优先级（单行折叠）→ 基线方案地图 → 8 情景矩阵；
  - 地图改读矩阵固定第 0 行「全部正常（当前基线）」结果，未运行完成时显示
    「等待矩阵首次运行」；右侧推演结论同步改为该行结果；
  - 删除 `PlanStressTest.tsx/.css` 与相关 state / `runStress`，矩阵重算 useEffect 保留。
- Bug A（矩阵不跟随人数）：矩阵副标题人数直接取当次渲染的 `estimatedPersonsValue`，
  人数/时限变化经 500ms debounce 触发全矩阵重算；左侧勾选删除后不再产生
  「勾选会改变矩阵」的误读。
- Bug B（建议像用户自己关的闸口）：`buildConsolidatedAdvice` 在情景自带
  `disabled_exits` 非空时追加注脚「（注：该闸口由本情景「X」关闭，非左侧勾选）」，
  矩阵展开建议新增「综合措施顺序」区块展示 `actions`（含该注脚）。
  仅新增注脚，不改原有出口/通道/时限/区域建议逻辑。
- P2 `/live`（纯前端）：
  - 删除 `StaffContract`（值守与指令字段重复卡）、`DroneFeed`、`UavMissionCard`
    调用、函数/组件与 CSS；`staff` state 与 `mvpApi.staff()` 保留（`DutyTable` 仍用）；
  - 进场中列改为 `PerceptionSourceCard`，散场中列仅保留疏散路线图；
  - `PerceptionSourceCard` 删除「实时视频源 未接入」「无人机回传」两行，保留
    「无人机 N 架可用 · 事件驱动 · 无在执行航次」、当前数据来源、最近有效观测与
    `POST /api/v1/safety/observations` 接入端点；「路线是否依赖视频 → 否」保留；
  - 删除英文 kicker（PERCEPTION SOURCE / THRESHOLD EVENTS / UAV MISSION /
    STAFF CONTRACT / 与 h2 重复的 `occ-kicker`），中文 h2 全部保留。
- 验证（本机，2026-11-27）：前端 `npm test` **61/61**、`npm run build` 通过；
  后端未改动（`git status` 中 backend 差异为此前轮次）。`POST /api/v1/safety/plan/simulate`
  「中段全失效」30,000 → `NORMAL` / 119 条路线，130,000 → `REJECT` / `unresolved_demand`。
- 边界：本轮只做前端删减与文案修正，未新增任何能力；地图仅代表矩阵基线行推演，
  不代表现场已发布方案；无浏览器自动化，按钮级点击路径仍为人工 / 手工核验范围。

### 2026-11-27：接入三阳广场仿真数据包 · 新增 `/sanyang`（第十四轮）

- 数据入仓：`data/sanyang/` 共 12 个文件、**2,251,335 字节（2.15 MiB）**：
  `map/hankou_full_4tier_wgs84.geojson`（535 feature）/ `map/sanyang_cameras_v1.json`
  （28 机位，含 `fov_polygon_wgs84`）/ `map/teammate_gate_alignment.json`（G01–G14）/
  `crowd-sim/summary.json` / `crowd-sim/region_state_batch.schema.json` /
  `crowd-sim/samples/*`（60 条 5s 批次 jsonl + 5 个 CSV 样例）/ `PROVENANCE.md`。
- 后端只新增 `backend/src/api/v1/sanyang.ts`（只读 5 接口）并在 `app.ts` 挂载
  `/api/v1/sanyang`；**未改 `services/**`、未改 `data/scenarios/hankou-mvp.json`**：
  - `/summary`、`/cameras`、`/gates` 原样返回；
  - `/map` 原样返回 535 feature，`?simplify=1` 只返回 9 个面状要素；
  - `/batches?from&limit` 分页（默认 60，上限 200），越界返回空数组 + `next_from:null`；
  - 文件缺失 → `404 SANYANG_DATA_MISSING`（含 `data/sanyang/...` 路径提示），无假数据兜底；
  - 路径通过 `config/paths.ts` 的 `resolveDataPath('sanyang', ...)` 解析，支持 `DATA_ROOT`。
- 前端新增 `services/sanyangApi.ts`、`pages/sanyang/{SanyangPage,useSanyangData}` 与
  4 个组件（`SanyangMap` / `DayCurvePanel` / `SamplePlaybackPanel` / `RegionTable`）；
  `App.tsx` 加 `/sanyang` 路由，`TopBar` 在「现场总览」与「决策回放」之间加「三阳广场」。
  **未修改** `safetyApi.ts` / `mvpApi.ts` / `perceptionApi.ts`，未引入图表/地图库。
- 页面事实：
  - 顶部警示条原文照抄（合成模拟、seed 20261115、28 台机位均为虚拟、UAV-01 未接真机、指向 PROVENANCE.md）；
  - 左列 6 个数字为 `summary.metrics`（73,005 / 1,203 / 82 / 4,923(15:52) / 8,083(20:12) / 4,566,516）；
    曲线为 4 个关键点连接 + 2 个 1Hz 窗口阴影带，明确标注「不是逐 5 秒采样」；
    07:06 / 12:15 由生成脚本节律参数反推（summary 未记录），0/24 点端点用 00:00–00:04 样例均值；
  - 中列纯 SVG 渲染 535 feature 中的面/线/点要素（含 248 中心线 / 82 图边 / 32 台阶 / 14 坡道 /
    40 封闭交叉 / 14 闸口标签 / 28 机位 FOV / UAV-01 菱形标记），无第三方地图库；
  - 分区热力：底图 geojson **无 `zone_id`**（已实测），按规则降级到右列 12 分区表按密度上色，
    地图不绘制推测多边形，并在图下显式说明；
  - 右列回放面板按 0.5s 前进 5s 窗口，含「17,280 窗口中 60 个 / 覆盖率 0.35% / 凌晨低谷」警示；
    12 分区表按 `density_persons_m2` 降序，四档色阶与 `OccupancyGrid` 一致，
    `observation_status=synthetic_ground_truth` 以 warn 小字展示，Z12 标高 provenance 保留。
- 验证（本机，2026-11-27）：
  - 后端 `npm run build` 0 error；`npm test` **358/358**（新增 8 例 sanyang 契约测试）；
  - 前端 `npm run build` 0 error；`npm test` **81/81**（新增 20 例三阳渲染 / 只读页测试，
    含 SanyangMap / DayCurvePanel / RegionTable / SamplePlaybackPanel 与页面集成）；
  - HTTP 实测（8010）：`summary` 200 / `cameras` 200 & 28 台 / `gates` 200 & 14 座 /
    `map` 200 & 535 feature（simplify 9）/ `batches?limit=60` 200 & 60 条（00:00:00→00:04:55）；
  - Playwright（1440 / 1500 / 1280 / 1024 视口）：页面无 console error、无失败请求；
    文档级无横向溢出（1024 下仅分区表在自身滚动容器内横向滚动，脚注已说明）；
    DOM 实测 14 个闸口标签（G01 江汉门 … G14 黄浦门）、28 个 FOV、UAV 标记 1 个、
    曲线关键点 4 个 / 窗口带 2 个、分区表 12 行；点击「播放」后批次 #1 → #4。
- 边界：本页是**独立演示场景**（12 分区 / 14 闸口 / 28 机位），编号与口径不同于主基线
  （44 区域 / 11 出口 / 78 走廊），不参与安全判定、规划、校验或工单；
  全天原始大表（约 3.5 GB）未随仓库分发，60 条样例仅覆盖 0.35% 且为凌晨低谷；
  全部数据为合成模拟，不得表述为真实场馆测绘或实际客流。

### 2026-11-27：区域按「原因」染色 + 阈值面板三分组 + 活动进行只看 33 区域（第十六轮）

- 新增纯前端派生函数 `deriveZoneAlert`（`commandCenterUtils.ts`），严格优先级：
  无有效观测 → `none` → 占用率 ≥85% → `capacity_critical` → ≥75% → `capacity_high`
  → 密度 ≥0.5 人/㎡ → `density_threshold` → `no_local_exit` / `area_not_measured` /
  `untrusted` → `structural_only` → `none`。阈值与 0.5 人/㎡ 的密度门限是**展示用**常量，
  不是后端安全阈值。
- 关键原因：后端 `risk.level` 是「密度 + 结构性风险」混合判定（真实数据里
  `R_S01_L1_CREST` 密度 0.04 却是 `high`，原因是 `no_local_exit`），直接拿来染色会把
  「没有本地出口」误读成「人多」。因此地图颜色一律由观测 / 容量 / 识别出的结构信号派生，
  `structural_only` **只写面板文字、不染色**，每一圈彩色边框都能回指面板里的一条原因。
- 新增 `ZoneAlertOverlay`（独立叠层 SVG，`pointer-events:none`、`aria-hidden`）：
  不改 `NetworkMap.tsx`，viewBox 复刻 `NetworkMap` 的 `max(right/bottom) + 40` 外框，
  与主地图共享 `zoom` / `center`。实测（Playwright，1600×1050）主地图与覆盖层
  `viewBox = 0 0 2380 575`，`boundingBox` 完全一致；`/legacy` 指挥大屏同理。
- 阈值面板 `ThresholdCard` 拆成三组：① 容量告急（≥75%，行内标「容量告急 / 容量偏高」，
  按占用率降序，前 4 条 + 展开）② 密度超阈（≥0.5 人/㎡）③ 结构性风险（默认折叠，
  可展开）。每行显示「高风险原因：占用率 267%（18,000 / 6,750 人）」或
  「密度 0.62 人/㎡ 超过阈值 0.5 人/㎡」，并新增 `onLocate`（地图定位）按钮。
- 图例：`MapLegend` 8 → 11 项，补「容量告急 ≥85% / 快满 75–85% / 密度超阈 ≥0.5 人/㎡」
  与「结构性风险不染色」说明；`Panels.Legend`（指挥大屏）同步三条色块。
- `/live` 活动进行段只展示 33 个非闸口区域（`excludeGatePlazaRegions`，`_PLAZA` 后缀
  为闸口广场）；占用表表头加 `scopeNote`「仅 33 个非闸口区域」，页面加范围说明。
  闸口广场仍保留在进场 / 散场段与全场馆 KPI（容量合计、建议疏散区域）里，
  避免把闸口的人从总数里抹掉；散场路线图仍按 44 区域规划。
- 验证（本机，2026-11-27）：
  - 前端 `npm test` **105/105**（新增 `deriveZoneAlert` 13 例、`ZoneAlertOverlay` 3 例、
    阈值三分组 5 例、占用表 `scopeNote` 2 例、指挥大屏覆盖层对齐 1 例）；
    `npm run build` 0 error；
  - 后端未改动（`git status` 中 backend 差异为此前轮次）：`npm test` **358/358**；
    `npm run demo` A/B/C 三场景最终状态与 `expected_state` 一致；
  - Playwright 实测：`/live` 活动进行 33 张占用卡 + 3 个分组 + 表头范围说明；
    散场图例展开 11 项并含结构性说明；`/legacy` 覆盖层 1 个、viewBox 相同、3 个色块；
    无 console error / page error。
- 边界：染色是**展示层推断**，不是校验器结论，也不改变四态；`DEGRADED` 或观测过期时
  不染色（未知一律不可用）。结构性风险数量可能很大（本轮实测 33 个区域都带
  `no_local_exit`），因此默认折叠，且不参与地图颜色。演示注入的观测仍为
  `source=simulation`，不代表现场测量。

### 为什么疏散路线不能画在三阳广场实景地图上（第十七轮）

三阳广场数据包（`data/sanyang/map/hankou_full_4tier_wgs84.geojson` +
`teammate_gate_alignment.json` + `sanyang_cameras_v1.json`）提供的是 **WGS84 经纬度**路网，
而现有疏散规划使用 **米制局部坐标**（44 区域 / 78 走廊 / 11 出口，`geometry: {x, y, width, height}`，
实测范围 x 0–2340 / y 55–535）。两套坐标系之间**没有任何配准关系**。

| 项 | 现有 safety 基线 | 三阳数据包 |
| --- | --- | --- |
| 坐标系 | 米制局部坐标（无地理原点） | WGS84 经纬度 |
| 区域 | 44 个 `R_*`（`R_GATE_01_PLAZA` / `R_S01_L1_CREST` …） | 12 个 `Z*`（`Z01_G09_GATE` / `Z05_CHRYSANTHEMUM_MAIN` …） |
| 出口 | 11 个（`GATE_01_G01` … `GATE_11_G11`） | 14 个闸口（`G01`–`G14`） |
| 走廊 | 78 条（`corridor_id` 编号） | 248 条 `flat_corridor_centerline` |

规划结果 `plan.routes[].steps[].corridor_id` 指向的是现有 78 条走廊；geojson 里的
`flat_corridor_centerline` 是另一套编号（248 条）。要把路线画到 geojson 上，必须先建立
「44 个区域 / 78 条走廊 → 经纬度」的配准表，**而这份对应表不存在**，也无法从现有数据推导。
`SANYANG_DATA_PACKAGE_BRIEF.md` 第 7 节同样明确：两者编号与口径不同，接入时作为
回放/演示数据源，**不得覆盖现有 safety 基线与现有观测契约**。

另一个更朴素的原因是「地图范围与数据范围不一致」：`hankou_full_4tier_wgs84.geojson`
覆盖汉口江滩**全段**（约 2.1km × 3.3km），而 28 台机位只分布在
lon 114.300033–114.304922 / lat 30.592645–30.598279（约 470m × 640m）的核心段；
535 个 feature 中只有 223 个与三阳全段 bbox 相交、166 个与核心段 bbox 相交；其中会被绘制的 425 个要素里，核心段视口内仅 143 个、三阳全段视口内 180 个，其余分布在上游与下游段，另有 110 个点节点 / 闸口标记等辅助要素本来就不进 SVG。
整幅渲染会让人误以为"整条江滩都有数据"。

因此本轮（第十七轮）只做两件低风险的事：

1. `/sanyang` 地图默认聚焦 **三阳核心段**（`frontend/src/pages/sanyang/sanyangBounds.ts`
   的 `SANYANG_CORE_BOUNDS`），可切换 **三阳全段**（`SANYANG_FULL_BOUNDS`）；
   视口外要素按 `data-in-view="false"` 灰化（opacity .15），左下角 160×80 缩略条
   用汉口全段轮廓标出当前视口位置与「全段 2.1km × 3.3km」。
2. 主系统（`/legacy`、`/`、`/plan`、`/live`）的拓扑网**不做任何替换或叠加**：
   现有 44 区域的外包络本身就构成江滩条带形状，从 geojson 叠加轮廓带来的信息量接近零，
   却要引入一套坐标换算和许可不明的地图数据。

结论：三阳数据包仅作为**独立演示场景**（`/sanyang`）使用，不参与疏散规划，也不替换主系统地图。
若要合并，需先建立两套编号的地理配准表（测绘 + 摄像机内外参 + 现场标定），属于后续工作，
届时须按 `docs/LIMITATIONS.md` 的验证等级要求单独记录，不得把本轮的合成演示表述为真实场馆测绘。

### 2026-11-27：仓库清理 · 三阳地图聚焦核心段 · P1 恢复闸口/区域勾选（第十七轮）

- 仓库清理（最先执行，避免 36.88 MB 大文件进入历史）：
  - `git rm -r --cached gpt-6` 把上游原包移出暂存区（磁盘文件保留，答辩仍可打开回放 HTML）；
  - `.gitignore` 追加 `gpt-6/`（原包含 19.3 MB webm / 7.2 MB html / 4.8 MB png 与重复的 UTM 版 geojson）；
  - `data/sanyang/` 12 个精简文件入库，合计 2,251,776 字节（约 2.15 MB）；
  - 未执行 `git add -A`；本轮未 commit、未 push。
- `/sanyang` 改为「默认核心段 + 可切全段 + 全段缩略定位条」：
  - 新增 `frontend/src/pages/sanyang/sanyangBounds.ts`：`SANYANG_CORE_BOUNDS`
    （lon 114.2990–114.3060 / lat 30.5920–30.5990，28 机位与 12 分区所在）、
    `SANYANG_FULL_BOUNDS`（含 G07 一元门 → G12 长春门）、`HANKOU_FULL_BOUNDS`（原 geojson 全段）；
  - `makeProjection` 以范围中心纬度做 cos 校正的等距投影，`canvasHeight` / `canvasWidth`
    按范围宽高比推算画布，底图不被拉伸；实测核心段 viewBox `0 0 640 744`、全段 `0 0 640 1137`；
  - 视口外要素仍渲染但标 `data-in-view="false"`（CSS opacity .15），保留「外面还有」的上下文；
    视口内计数只统计真正绘制的要素：核心段 **143 / 425**、全段 **180 / 425**
    （535 个 feature 里 110 个是 graph_node / 闸口标记等辅助要素，本来就不进 SVG）；
  - header 新增「核心段 / 全段」两个 `aria-pressed` 按钮，默认核心段；
  - 左下角新增 160×80 全段定位缩略条：43 个面状要素轮廓 + 当前视口框
    （核心段 16.24×18.87、全段 19.72×35.03 缩略坐标），标注「全段 2.1km × 3.3km / 当前视图：…」；
  - 页面副标题说明「底图是江滩全段，28 台机位只占约 470m × 640m 核心段」。
- P1 恢复「闸口失效 / 局部区域封控」勾选（默认折叠、**不恢复**「生成预案」按钮）：
  - `expanded` 初始 `null`，展开后按当前场景列出 11 个出口（带 `status`）与 44 个区域；
  - 勾选变化 500 ms 防抖后自动 `POST /api/v1/safety/plan/simulate`，请求带
    `disabled_exits` / `closed_regions` / `horizon_minutes` / `estimated_persons` 与
    `scenario_name = 手工勾选：…`；用 `simulationSeq` 丢弃过期响应；
  - 未勾选时地图回落到矩阵第一行；勾选情景结果只在**地图**展示，标题改「勾选情景方案」
    并标注「… · 只读推演结果，未经审批」；右侧「推演结论」仍只报基线行；
  - 恢复 `.plan-scenario` / `.plan-check` / `.plan-options` / `.plan-option-grid` 等样式。
- `docs/PROJECT_STATUS.md` 追加「为什么疏散路线不能画在三阳广场实景地图上」（见上一节）。
- 红线遵守：未改 `backend/**`、未改 `data/scenarios/hankou-mvp.json`、未改 `NetworkMap.tsx` 的 JSX、
  未用 geojson 替换拓扑网、未恢复「生成预案」按钮、未让勾选区默认展开、未新增颜色变量、未删除测试文件。
- 验证（本机，2026-11-27）：
  - 前端 `npx tsc --noEmit` 0 error；`npm test` **114/114**（18 个文件；本轮新增
    三阳地图范围 / 视图切换 / 缩略条 3 例与预案勾选区 5 例）；`npm run build` 0 error；
  - Playwright（1600×1050，vite 5173 + backend 8010 `/health`=200）：`/sanyang` 默认核心段
    `viewBox 0 0 640 744`、视口内 143、缩略条 43 个轮廓 + 视口框；切全段后
    `viewBox 0 0 640 1137`、视口内 180；两处标签文案正确；
  - Playwright `/plan`：默认 0 个选项、2 个「已选 0 个 · 展开」、无「生成预案」按钮；展开后 11 个出口；
    勾选 2 个闸口 → `data-source=selection`、标题「勾选情景方案」、来源
    「手工勾选：闸口失效 2 个 · 只读推演结果，未经审批」（后端实时返回 136 条已校验路线）；
    「清空」后回落 `baseline`；全程无 console error / page error；
  - 后端未改动，本轮未重跑后端用例；`git status` 中的 backend 差异为此前轮次。
- 边界：三阳地图是**合成演示**（seed 20261115），灰化与漂移只影响观感，不改变任何安全判定；
  P1 勾选触发的仍是只读推演，不写入运行状态、不代表已审批或可执行；
  四态与 `stale` / `DEGRADED` 结论不受本改动影响。

### 2026-11-27：恢复「生成预案」按钮 · 三阳回放可感知（第十八轮）

用户实测反馈两个体验缺陷：① `/plan` 勾选闸口后只有地图静默变化，左侧参数面板没有
「正在推演 / 已完成」反馈；② `/sanyang` 点播放看不出变化——样例只有 60 条
（00:00:00 → 00:04:55，全园 25–29 人），12 个分区里同时有人活动的最多 8 个，
且有 1 个分区（`Z11_TIER2_SOUTH_PLAZA`）60 条全程 0 人。这是**数据限制**，不是播放 bug，
但可以用速度与视觉提示让它「可感知」。

- `/plan` 恢复显式「生成预案」按钮（第十七轮的 500 ms 防抖自动重算**保留**）：
  - 参数面板底部新增 `.plan-run-bar`：`.plan-run` 按钮 + `.plan-run-feedback`（`aria-live`，ok / warn / error 三态配色）；
  - `runSelected()` 走同一个只读接口 `POST /api/v1/safety/plan/simulate`，反馈文案
    「已生成：四态 X · 方案 a/b · 路线 n 条 · 耗时 t 毫秒」；四态 REJECT 记 warn，请求失败记 error；
  - 未勾选任何闸口 / 区域时点按钮只给 warn 提示（不发请求、不报错、不影响基线行）；
  - 自动重算只写 `simulation`（地图数据），**不碰** `runFeedback`：实测勾第 3 个闸口触发重算后反馈保留；
  - 参数面板右上角追加勾选摘要：`预计 30,000 人 · 20 分钟 · 已勾选 2 个闸口`，未勾选时 `· 未勾选任何情景`。
- `/sanyang` 回放可感知化（数据与接口未改，只改播放与呈现）：
  - 播放间隔 500 ms → **200 ms**（1×）；新增 `播放速度` 选择 0.5× / 1× / 2×（400 / 200 / 100 ms 每批，默认 1×）；
  - 12 分区表：当前批次 `inflow_count > 0 || outflow_count > 0` 的行标 `data-changing="true"`
    （左侧 inset 2 px 强调色边 + 5% 淡底），并在「进/出」列显示 `↑进 ↓出`；无流量仍写 `进/出`；
  - 「全园在园人数」下方新增 `（当前批次 00:00:00 · 全园 25 人 · 活跃分区 4 / 12）`，
    活跃分区 = 人数 > 0 或 有进出流量（只看当前批次，不推断）；
  - 警示条后追加「凌晨低谷说明」：人数区间、同时有人活动的分区上限、全程 0 人的分区数
    **全部由批次本身统计**；两个高峰（15:52 / 4,923 人、20:12 / 8,083 人）来自后端
    `summary.metrics`（`SanyangPage` 以 `peaks` 传入），summary 缺失时只指向全天曲线、不写死数字；
  - 分区人数点位：`summary.json.zones` 只有面积、没有中心坐标，geojson 535 个要素**没有** `zone_id`，
    按「无分区多边形则不画点位」不绘制，并把降级说明写进地图脚注与组件注释（不做推测定位）。
- 红线遵守：未改 `backend/**`、`data/sanyang/**`、`frontend/src/services/**`；未伪造人数 / 流量；
  未删第十七轮的防抖自动重算；未换浅色主题、未新增颜色变量；未删除任何测试文件。
- 验证（本机，2026-11-27；vite 5173 + backend 8010）：
  - 前端 `npx tsc --noEmit` 0 error；`npm test` **122/122**（18 个文件，本轮新增 8 例：
    预案按钮 / 反馈 / 未勾选 warn 3 例、回放速度 / 活跃分区 / ↑↓ 标记 / 峰值与降级 5 例）；
    `npm run build` 0 error；
  - Playwright `/plan`（1600×1000）：勾 2 个闸口 → 点「生成预案」→
    `已生成：四态 NORMAL · 方案 30000/30000 · 路线 136 条 · 耗时 19 毫秒`（`data-state=ok`），
    地图标题「勾选情景方案」；未勾选时点按钮 → `data-state=warn` 提示，无 console / page error；
  - Playwright `/sanyang`：1× 播完 60 条 **12.2 秒**（1/60 → 60/60）；活跃分区抽样
    4/12（00:00:00）、6/12（00:01:40）、8/12（00:03:20）、6/12（00:04:55）；
    首批有 ↑↓ 标记的分区为 Z01_G09_GATE / Z02_G08_GATE / Z03_G07_GATE / Z08_GREENWAY_CORRIDOR；
    凌晨低谷说明实际渲染为「全园 25–29 人 · 最多 8 / 12 个分区同时有人 · 1 个分区全程 0 人 …
    菊花会 15:52 峰值 4,923 人 / 晚高峰 20:12 峰值 8,083 人」，无 console / page error；
  - 临时核验脚本 `frontend/e2e/tmp-check-18.mjs`、`tmp-check-18b.mjs` 已删除，
    `frontend/e2e` 只剩 `smoke.mjs` 与 `capture-submission.mjs`。
- 边界：按钮反馈与自动重算都是只读推演，不写运行状态、不发布方案、不代表已审批；
  回放高亮与「活跃分区」只反映合成样例（seed 20261115）的 5 s 窗口统计，不是真实检测精度；
  1× = 200 ms 是把 5 s 窗口压缩播放，仍不代表全天客流水平。本轮未 commit、未 push。

### 2026-11-29：注入演示改为 5 档梯度（第二十轮）

用户反馈：三档注入「不够有说服力，因为都过于极端」——A 无拥堵、C 全拥堵、B 只一个密度过大。
本轮把演示改成 5 档连续梯度，覆盖「常态 → 压力上升 → 系统重分配 → 突破极限 → 极端崩溃」。
纯前端改动，未触碰后端。

- `frontend/src/pages/live/demoPresets.ts` 改为 5 档（数值沿用本轮后端 `SafetyDecisionService`
  实测表，未自行推算），字段改为 `level` + `expected.approxPersons / approxRoutes / validationPass / routeDisplay`：

  | 档 | 加压对象 | 占用率 | 四态 | 人数 | 路线 | 校验 | 地图 |
  | --- | --- | --- | --- | --- | --- | --- | --- |
  | A 常态 | 只铺底 | — | NORMAL | 22,100 | 84 | 通过 | 绿色实线 |
  | B 轻微聚集 | 中段 5 个滩顶 | 15% | NORMAL | 43,120 | 133 | 通过 | 绿色实线 |
  | C 局部高危（主线） | 中段 5 个滩顶 | 25% | NORMAL | 60,800 | 204 | 通过 | 绿色实线 |
  | D 容量告急 | 中段 5 个滩顶 | 40% | REJECT | 87,320 | 185（候选） | 未通过 | 黄橙虚线 |
  | E 全域过载 | 全部 44 个区域 | 80% | REJECT | 448,640 | 195（候选） | 未通过 | 黄橙虚线 |

  `ALL_REGION_IDS` 恰为 44 个（11 闸口广场 + 11 滩顶 + 11 耐水生态带 + 11 亲水步道），由单元测试
  断言长度与唯一性；`MID_CREST = R_S04~R_S08 _L1_CREST`。**25% 仍是「仍可通过校验」的上界，26% 即 REJECT**。
- `DemoInjectButton` 面板改造（`frontend/src/pages/live/components/DemoInjectButton.tsx` + `.css`）：
  - 档位选择从下拉改为 5 个可点击强度档块，每块 5 段强度条按 `level` 填充，
    颜色 0–2 绿 / 3 黄 / 4 红（`data-level` 驱动，未新增颜色变量）；选中档 `aria-pressed` + 强调色描边；
  - C 档带 `.demo-preset-key`「主线」徽章；选中档下方显示 `description` 与一行式
    「预期：四态 · 约 N 人 · N 条路线 · 校验… · 绿色实线/黄色候选线」（由 `expectedText()` 单行拼接，
    避免 JSX 断行吃掉空格）；
  - 动作区：`[按此档注入]`（走 reset → 铺底 → 加压 三步串行）/ `[恢复基线（A 档）]` / `[清除全部观测]`；
  - 「实测结果」改为四行对照表（四态 / 人数 / 路线 / 校验），逐行 ✓ 或 ⚠，整行不符标黄，
    并附「⚠ 与预期不同（可能因观测过期或区域 ID 不匹配）」；路线数按 `expected.routeDisplay`
    取 `plan.routes` 或 `candidate_plan.routes`（不再按四态猜）；
  - 自定义加压保留为独立区块「自定义加压（在 A 档基础上）」：目标区域 / 目标占用率 / `[应用自定义]`，
    下拉不再切换档位、也不清除已有的档位对照结果；
  - 「保持新鲜（每 45 秒重放）」「清除全部观测」与三步流程说明保留。
- 红线遵守：未改 `backend/**`、`frontend/src/services/**`；预期数值全部来自实测表；未删除
  reset → 铺底 → 加压串行逻辑与 `comparePreset` 对照功能；未把深色主题改成浅色、未新增颜色变量；
  未删除任何测试文件。
- 与指令的差异（3 条，均已实测确认合理）：
  1. C 档 label 写为 `C · 局部高危`（不带「（主线）」），主线改用徽章呈现，避免同时出现两次「主线」；
  2. `RATES` 保留 `[10, 15, 20, 25, 30, 40, 50, 70, 80, 85, 100]`——E 档 80% 必须存在于下拉，
     否则 `select` 会静默回落到 10%（本轮在单测里实测到该现象后才补回 80）；
  3. `ALL_REGION_IDS` 导出以便单元测试断言 44 个；对照表「路线」行保留「（候选，未发布）」、
     「校验」行保留硬违规代码（`未通过 · unresolved_demand`），便于审计；
  4. E 档 `description` 未沿用「标记 44 个区域为容量告急」——按前端四档口径
     （`occupancyRiskLevel`：≥ 0.85 才是 `critical`），80% 占用率属于「高风险 / watch–high」，
     因此改为「系统拒绝发布（REJECT），并给出 195 条候选方案供比较」，避免与风险分级定义冲突。
- 验证（本机，2026-11-29；vite 5173 + backend 8010）：
  - 前端 `npx tsc --noEmit` 0 error；`npm test` **127/127**（19 个文件；本轮新增 5 例：
    `demoPresets` 结构 4 例 + E 档「一次加压 44 个区域」1 例，`DemoInjectButton` 由 7 例扩为 8 例）；
    `npm run build` 0 error；后端 `npm test` **358/358** 未受影响；
  - Playwright `/live` 真点 5 档（逐档读取对照表与 `/status`），**全部 `data-match=true`、4/4 行 ✓、
    无 console / page error**：
    A `NORMAL` 22,100 / 84 条已校验 / 校验通过 / 地图 `validated`；
    B `NORMAL` 43,120 / 133 条 / 通过 / `validated`；
    C `NORMAL` 60,800 / 204 条 / 通过 / `validated`；
    D `REJECT` 87,320 / 185 条候选 / 未通过（1 条 hard 违规）/ `candidate`；
    E `REJECT` 448,640 / 195 条候选 / 未通过（1 条 hard 违规）/ `candidate`；
  - 收尾点「恢复基线（A 档）」回到 `NORMAL` / 84 条，未把演示留在过载档；
  - 布局实测：档块宽 87 px，初版 C 档标签横向溢出 19 px，改为可换行标签后 5 块 `scrollOverflow = 0`；
  - 临时脚本 `frontend/e2e/tmp-check-20.mjs`、`tmp-shot-20.mjs` 已删除，
    `frontend/e2e` 只剩 `smoke.mjs` 与 `capture-submission.mjs`。
- 边界：注入数据仍为 `source=simulation`；5 档数值只证明「本机 44 区域合成场景」下规划与校验的行为
  差异，不代表真实客流分布；D/E 档是「系统拒绝发布 + 给出候选方案供比较」，不是已完成疏散或已审批方案；
  「主线」只是答辩讲解顺序，不是安全结论。本轮未 commit、未 push。

### 2026-11-29：修复「残留已确认事件污染演示」（第二十一轮）

根因：`POST /observations/reset`（第十二轮）只清观测、不清事件。后端内存里遗留的一条已确认事件
（`corridor_closure` 关闭 G01 江汉门 / 洞庭门等出口）会持续缩小有效路网，使每次注入都落在
`REROUTE` / `REJECT`：A 档基线变 `REROUTE`、C 档（答辩主线）直接 `REJECT`，看起来像「注入没生效」。

- 后端（只改 API 层，`backend/src/services/**` 一行未动）：
  - `backend/src/api/v1/safety.ts` 新增 `POST /api/v1/safety/incidents/clear`（带 `writeGuard`）：
    记录清除前条数 → `getIncidentStore().clear()` → `recompute(actor, 'incident.clear')`，
    返回 `cleared / active_after / state / trace_id / reason`，并写一条 `incident.clear` 审计条目；
  - 新增 `backend/tests/safety/incidents-clear.test.ts`（3 例）：无鉴权 `401`；有事件时
    `cleared >= 1` 且 `active_after === 0` 且 `/status` 的 `active_incident_ids` 为空；
    清事件后**同一批观测**重算即回到 `NORMAL`（证明事件不再影响四态判定）。未改 `tests/helpers/**`。
- 前端：
  - `frontend/src/services/safetyApi.ts` 只追加 `clearIncidents()`（未改任何已有字段）；
  - `DemoInjectButton` 注入改为四步串行：① 清事件 → ② 清观测 → ③ 铺底 → ④ 加压；
    反馈追加「（已清除 N 条残留事件）」；「保持新鲜」仍走 `reset=false`，不清事件也不清观测，
    避免每 45 秒抹掉操作员真实登记的事件；
  - 面板顶部新增 `.demo-inject-incident-alert`：`status.state.active_incident_ids` 非空时提示
    「⚠ 检测到 N 条活跃事件（事件描述 + ID），会影响四态判定与路线显示。点击「按此档注入」会自动清除（仅用于演示复位）」；
    `LivePage` 把已有的 `liveStatus` 作为 `status` 传入，不额外发请求；
  - `comparePreset` 路线容差改为 ±5%（最低 ±2 条）；人数仍 ±1%；**四态仍严格相等**，未放宽容差；
  - 「清除全部观测」仍只清观测（不清事件），文案改为「清除只清空观测历史（不清事件）并重算…」。
- 验证（本机，2026-11-29，vite 5173 + backend 8010，后端已重启以加载新路由）：
  - 后端 `npm run build` 0 error；`npm test` **361/361**（新增 3 例）；
    前端 `npm test` **129/129**（19 个文件；`DemoInjectButton` 8 → 10 例）；`npm run build` 0 error；
    `npm run demo` 三场景 `NORMAL / REROUTE / REJECT` 全部符合 `expected_state`；`npm run demo:mvp` 三场景通过；
  - 根因复现（API 层）：确认事件关闭 `GATE_01_G01` + `GATE_02_G02` 后铺底 →
    `REROUTE` / 22,100 人 / 90 路 / 活跃事件 1 → 调 `clear`（`cleared=1, active_after=0`）→
    同一批观测重算 → `NORMAL` / 84 路；
  - 五档实测（**每档前都调** `/incidents/clear` + `/observations/reset`）：

    | 档 | 四态 | 人数 | 路线 | 校验 | 显示 | 预期 |
    | --- | --- | --- | --- | --- | --- | --- |
    | A 常态 | NORMAL | 22,100 | 84 | 通过 | `validated` | 一致 |
    | B 轻微 15% | NORMAL | 43,120 | 133 | 通过 | `validated` | 一致 |
    | C 高危 25% | NORMAL | 60,800 | 204 | 通过 | `validated` | 一致 |
    | D 告急 40% | REJECT | 87,320 | 185 | 未通过（`unresolved_demand`） | `candidate` | 一致 |
    | E 过载 80% | REJECT | 448,640 | 195 | 未通过（`unresolved_demand`） | `candidate` | 一致 |

  - Playwright `/live`：先造 1 条残留事件 → 面板顶部告警可见 → 点 C 档注入 → 对照表
    `data-match=true`、4/4 ✓、反馈含「（已清除 1 条残留事件）」→ 告警随状态刷新消失 →
    恢复 A 档回到 84 条；console / page error 均为 0；
  - 临时脚本 `frontend/e2e/tmp-round21-check.mjs`、`tmp-round21-ui.mjs` 已删除。
- 部署提示：后端 `dev` 脚本为 `tsx src/index.ts`（无 watch），新增路由必须重启后端；
  本机 8010 已重启（内存中的残留事件随之清空），5173 前端未重启。
- 边界（如实记录）：本轮按要求不动 `services/**`，因此 `clear` 不会递增 `constraintVersion`
  （清事件=放宽约束）；清除后立即重算并写审计，但已有 MVP 工单不会因本次 `clear` 自动标记 `stale`。
  演示复位场景可接受；**生产语义下清除单个事件应走 `POST /incidents/:id/resolve`（会递增约束版本）**。
  `clear` 不伪造观测，也不改变「四态由观测可信度与独立校验决定」这条链路。

### 2026-11-29：删除旧版前端遗留（第十九轮）

用户反馈：顶部导航「注入演示数据⌄」下拉里的「推演 C」会把全场堆到 2,934,400 人 / 44 个区域 / `REJECT`，
与 P2 页内五档注入（C 档 60,800 人 / 204 路 / `NORMAL`）完全不是一回事；旧菜单挡住新版入口，且 `/legacy` 仍在导航里。
本轮只删旧版遗留，**未改后端、未改 `DemoInjectButton` 四步注入、未改五档参数**。

- 删除（前端）：
  - `/legacy` 路由与懒加载导入（`App.tsx`）、导航项「旧版」（`TopBar.tsx`）；
  - 旧版大屏与面板：`CommandCenterPage.tsx`、`MvpPanels.tsx/.css`、`SimulationPanel.tsx/.css`、
    `ThemeSettings.tsx/.css`、`components/Panels.tsx`，以及对应 2 个测试；
  - `TopBar` 演示菜单：`mvpApi` 导入、`actionErrorMessage`、`demoOpen/busy` state、`run/reset`、
    `sg-demo-wrap` 整块，以及 `TopBar.css` 的 `.sg-demo-*` 规则（含 560px 媒体查询内的那条）。
- 保留（有引用，不能删）：
  - `pages/command-center/CommandCenterPage.css`：`LivePage.tsx` / `PlanPage.tsx` / `ReplayPage.tsx`
    直接 `import '../command-center/CommandCenterPage.css'`（跨页共用的地图/面板样式，1,422 行），删了会掉样式；
  - `components/NetworkMap|MapLegend|MapLineAnnotations|ZoneAlertOverlay`、`commandCenterUtils.ts`、
    `PerceptionReplayPanel.*` 及其测试；`DemoInjectButton.tsx`、`demoPresets.ts` 与五档参数；`mvpApi.ts`。
- `mvpApi` 剩余使用位置（均为新页面正常功能，故保留该文件）：
  `TopBar` 已不再引用；`LivePage`（`dashboard` / `staff` / 仿真控制）、`PlanPage`（`multiRegion`）、
  `StaffPage`（`staffLogin` / `workOrders` / `accept` / `start` / `fail` / `complete`）、`AuditPage`、`DutyTable`（仅类型）。
- 文档同步（只说事实，不追溯修改历史记录）：
  - `README.md` 目录图改为 5 个新页面 + `command-center/components` 共用组件；
  - `docs/MVP_ARCHITECTURE.md` 目录树标注旧大屏已删除、MVP 面板并入新页面；
  - `docs/DEMO_SCRIPT_FRONTEND.md` 顶部加「界面基线已变更」告示：本文件仍指向已删除的「推演 A/B/C」「重置」
    「界面配色」「系统仿真」，**尚未按新版重写**（列为待办，不能用旧分镜上台演示）；
  - `submission/VERIFICATION.md`、`docs/SUBMISSION_PACKAGE.md`：`01/02/04/05-command-center*.png`
    标注为旧版 `/legacy` 页面拍摄、仅作历史证据，重跑截图脚本时 `/` 会重定向到 `/plan`。
- 验证（本机）：前端 `npm run build` 0 error；`npm test` **17 文件 / 119 用例全部通过**
  （删掉 `CommandCenterPage.test.tsx`、`MvpPanels.test.tsx` 共 10 例，原 19 文件/129 例）；
  `node frontend/e2e/smoke.mjs` 通过（登录 → `/plan` 加载 → 经代理读 `/safety/status`）。
- 边界：删除的是前端旧版展示层，`backend/**` 一字未动；`POST /demo/:id/run` 等旧接口仍留在后端，
  只是前端不再有入口，接口仍可被脚本调用。本轮未 commit、未 push。
### 2026-11-27：地图着色改为占用率四级分档（第二十二轮）

用户反馈：地图上「看不到颜色」或「只有红色」——旧分档只有 85% / 75% 两级，而五档演示的实际占用率是
6% / 15% / 25% / 40% / 80%，5 档里只有 E 档（80% ≥75%）能着色；本场景 `area_provenance` 全部是
`estimated`，`DEFAULT_DENSITY_THRESHOLD = 0.5`（人/㎡）几乎不触发，密度不能作为染色判据。
本轮**纯前端**（`backend/**` 与 `frontend/src/services/**` 一字未动）。

- 占用率阈值（`frontend/src/pages/command-center/commandCenterUtils.ts`）：
  - 新增 `CAPACITY_ATTENTION_RATIO = 0.25`、`CAPACITY_ELEVATED_RATIO = 0.50`，
    保留 `CAPACITY_HIGH_RATIO = 0.75`、`CAPACITY_CRITICAL_RATIO = 0.85`；
  - `ZoneAlertKind` 由 5 种扩为 7 种，新增 `capacity_elevated` / `capacity_attention`；
  - 判定顺序：无观测 → `none`；≥85% → `critical`；≥75% → `high`；≥50% → `elevated`；
    ≥25% → `attention`；密度 ≥0.5 → `density_threshold`；结构性信号 → `structural_only`；其余 `none`。
    **占用率优先于密度**（面积是估算值，密度不可靠）；`DEFAULT_DENSITY_THRESHOLD` 未下调；
  - 四档 `reasons` 统一由 `capacityReason()` 生成，追加「已超过在留容量，需立即疏散 / 接近在留容量上限 /
    超过半容量 / 已占四分之一容量」。
- 视觉（`CommandCenterPage.css` 末尾追加，未改已有 `risk-*` 规则）：
  四级可区分——`attention` 黄 `#f2c15c` 虚线 `5 4`（1.8px）→ `elevated` 橙 `#ff9b57` 虚线 `8 4`（2px）
  → `high` 橙实线 2.5px → `critical` 红 `#ff2d3f` 实线 3px + 闪烁。结构性风险仍**不染色**。
- 覆盖层 / 图例 / 面板：
  - `ZoneAlertOverlay.tsx` 用 `classOf(kind)` 映射 5 种可染色 kind，`structural_only` / `none` 返回 `null` 不绘制；
  - `MapLegend.tsx` 图元 11 → 13 类（新增「关注 25–50%」「上升 50–75%」），并新增折叠态最高等级摘要
    `mapAlertBadgeText()`（如「• 5 个区域 ≥25%」）；`LivePage` / `PlanPage` 把已有的 `zoneAlerts` 传入，
    不新增后端请求；
  - `ThresholdCard.tsx` 容量组覆盖四档，组内先按档位（告急 → 偏高 → 上升 → 关注）再按占用率降序；
    表头改为「需疏散 X · 高 Y · 上升 Z · 关注 W · 结构 V」；徽章新增 `data-level="elevated|attention"`。
- 验证（本机，2026-11-27，vite 5173 + backend 8010）：
  - 前端 `npm run build` 0 error（387ms）；`npm test` **17 文件 / 127 用例全部通过**（新增 8 例）：
    `deriveZoneAlert` +5（25% 下界、49%/50% 边界、60% 中段、74%/75% 边界、占用率优先于密度）、
    `ZoneAlertOverlay` +1（四级都绘制、结构/正常不绘制）、`MapLegend` +1（折叠摘要）、
    `ThresholdCard` +1（四档排序与表头计数）；已有 6 个 `deriveZoneAlert` 用例与其余用例全部保留通过。
    图例总数 11 → 13 与 ThresholdCard 空态文案随行为变更同步更新断言（未删除任何用例）。
  - 五档实测（真实调用 `POST /incidents/clear` + `/observations/reset` + `/observations/simulate`*2，
    每档重置后再统计；散场时段 / 全部 44 区域）：

    | 档 | 四态 | 人数 | attention | elevated | high | critical | 密度 | 结构 | none | 地图有色框 |
    | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
    | A 常态 | NORMAL | 22,100 | 0 | 0 | 0 | 0 | 0 | 44 | 0 | 0 |
    | B 轻微 15% | NORMAL | 43,120 | 0 | 0 | 0 | 0 | 0 | 44 | 0 | 0 |
    | C 高危 25% | NORMAL | 60,800 | 5 | 0 | 0 | 0 | 0 | 39 | 0 | **5** |
    | D 告急 40% | REJECT | 87,320 | 5 | 0 | 0 | 0 | 0 | 39 | 0 | **5** |
    | E 过载 80% | REJECT | 448,640 | 0 | 0 | 44 | 0 | 0 | 0 | 0 | **44** |

  - Playwright（`/live`，`skyguard-time-segment=exit`）实测 DOM：
    C 档 `rect.zone-capacity-attention` = **5**，计算样式 `stroke rgb(242, 193, 92)`、`fill rgba(242,193,92,0.14)`、
    `stroke-dasharray 5px, 4px`、`1.8px`，折叠徽章「• 5 个区域 ≥25%」；D 档同样 5 个黄框；
    E 档 44 个 `zone-capacity-high`；额外自定义 60% / 90% 加压分别得到 5 个 `zone-capacity-elevated` /
    5 个 `zone-capacity-critical`，四档渲染全部可区分。console / page error 均为 0。
  - 临时脚本 `frontend/src/pages/command-center/__tests__/tmp-r22-tiers.test.ts`、
    `frontend/e2e/tmp-r22-visual.mjs` 用完即删。
- 边界（如实记录）：
  - 五档演示**不会**产生 elevated / critical：D 档 40% 落在 25–50（attention），E 档 80% 落在 75–85（high），
    `≥85%` 红框只在自定义加压或局部过载时出现；演示要展示橙框/红框必须手选区域加压（与既有五档参数一致，未改档位）；
  - A / B 档 44 个区域全部是 `structural_only`（`area_not_measured` 等结构性信号），因此地图仍然无色框——
    这是设计上的「结构性风险不染色」，不是着色失效；
  - 本轮未重启后端（只改前端），未 commit、未 push；本机状态留在 C 档（主线）便于演示

## 第二十三轮：注入失败要说明原因 + 观测过期提示（2026-11-27，纯前端）

> 现场现象：点「按此档注入」后地图不画路线、区域黄框一直在，面板只显示一行英文
> `Request failed with status code 401`。根因是 **token 24h 到期**（`auth.ts: expiresIn: '24h'`），
> 四步注入全部 401；后端 401 响应体只有 `error.code`、**没有 `message` 字段**，
> 旧 `errorMessageOf` 因此落到 axios 英文串，操作员误以为系统故障。

- `DemoInjectButton.tsx`
  - `errorMessageOf` 重写：401 → 「登录已过期（有效期 24 小时）…」/「未登录…」；403 → 无权限；
    404 → 接口不存在（提示重启后端）；5xx → `后端错误（HTTP n）：detail`；其余仍前缀「注入失败：」。
  - 401 判定优先看**请求是否携带过 Authorization**（`error.config.headers`），
    因为 `safetyApi` 的响应拦截器会先清掉 token，只看 `localStorage` 会把「过期」误判成「未登录」。
  - 401 时清除 `admin_token` / `admin_username`；与登录相关的错误条追加「前往登录 →」（`/login`）。
  - 注入 `catch` 分支清掉 `result` / `presetOutcome` / `message` 并触发 `onDone`，
    避免上一次成功文案与「与预期一致」对照盖住失败；**区域染色不在前端清空**，只由后端重算驱动。
  - 「保持新鲜」旁显示状态：`当前状态：未启用` ↔ `当前状态：运行中 · 每 45 秒重放 · 已重放 N 次`，
    N 仅统计定时器触发的重放，停止时归零。
- `services/safetyApi.ts`：**追加**响应拦截器，401 自动清除失效凭证（既有方法与字段未改）。
- `commandCenterUtils.ts`：新增 `degradedObservationHint(observationCount, maxAgeSeconds)`，
  有效期逐字取自场景 `max_observation_age_seconds`（90 秒是设计属性，前端不改写）。
- `LivePage.tsx` / `LivePage.css`：`DEGRADED` 时在地图下方追加 `.live-map-degraded-hint`，
  有观测 → 「观测有效期 90 秒…保持新鲜…每 45 秒自动重放」；无观测 → 「当前没有任何观测…点击任一档位」。
- 验证（本机，2026-11-27，vite 5173 + backend 8010，真实 401）：
  - `frontend npm run build` 0 error（504ms）；`npm test` **17 文件 / 137 用例全部通过**（新增 10 例）：
    `DemoInjectButton` +7（未登录 401、过期 401 并清凭证、拦截器先清 token 仍判过期、403、5xx、
    失败清旧对照 + `onDone`、保持新鲜计数 60s → N=1），`deriveZoneAlert` +3（`degradedObservationHint`）。
  - Playwright（`/live`，`skyguard-time-segment=exit`，未改后端）：
    - 未登录 + 401 → 面板文案 = 「未登录。请先点击右上角「登录」，使用 admin 账号登录后再注入。」
      + 「前往登录 →」（`href=/login`，出现 1 处），`admin_token` 已清除；
    - 携带过期 token + 401 → 「登录已过期（有效期 24 小时）…」，`admin_token` / `admin_username` 均清除，
      预期对照表 `.demo-inject-compare` = 0（旧结果已清）；
    - `DEGRADED` + 0 观测 → 「当前没有任何观测。请先在页面右上角「注入演示数据」中点击任一档位。」；
    - `DEGRADED` + 1 条观测（其余区域缺失）→ 「观测有效期 90 秒。若需要持续演示…保持新鲜…」；
    - 保持新鲜：启动后 0 次 → 50s 后「已重放 1 次」→ 停止后「当前状态：未启用」；
    - page error 0，console error 仅 4 条**预期内**的 401 网络记录（故意未登录写入）。
  - 临时脚本 `frontend/e2e/tmp-r23-verify.mjs` 用完即删；本轮**未修改** `backend/src/**`。
- 边界（如实记录）：
  - 401 的中文说明只覆盖**前端展示**；token 有效期仍为 24h，未做自动续期或静默刷新；
  - 注入失败后黄框是否消失取决于后端观测是否过期（前端不伪造、不清空染色）；
  - 保持新鲜计数是定时器次数，不代表每次重放都成功（写失败会在错误条说明）。

