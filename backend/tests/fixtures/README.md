# 测试夹具

`perception/citystreet-display/` 是 CityStreet C3 展示包的**测试专用副本**，
只用于验证解析、密度适配与 fail-closed 行为。

第十轮已把运行数据集恢复到 `data/perception/citystreet-display/`：

- `GET /api/v1/perception/displays` 在默认数据目录下返回包含 `citystreet-display` 的 1 个包；
- `GET /api/v1/perception/displays/citystreet-display/frames?limit=240` 返回 60 帧；
- 前端在 `/replay` 的「感知算法验证」区块展示该包；包缺失时明确显示「不可用」，不回退到合成数据。

测试通过临时 `DATA_ROOT` 指向本目录读取夹具，不改变生产默认数据根。
