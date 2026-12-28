# RemoteCompanion 汉化注入库 —— 云端编译工程

## 结构
- `Makefile`：Theos 工程定义，arm64 + arm64e 双切片，rootless 方案。
- `RCCompanionLocalize.plist`：注入进程过滤（RemoteCompanion / SpringBoard / camera / UIKit / assistivetouchd）。
- `.github/workflows/build.yml`：Actions 工作流，矩阵跑 `macos-26-intel` 与 `macos-latest`，编译前下载 `src/hook.c`、`src/dict.h`，编译双切片；成功后回推 `artifacts/RCCompanionLocalize.fat.dylib` 并上传构件 `rc-localize`。
- `splice_deb.sh`：把新编译的 fat dylib 替换进 zh13 基线 deb。

## 构建
- 触发：push、手动 `workflow_dispatch`、定时 `*/20 * * * *` 自动重试。
- 产物已存在时后续运行自动跳过编译。
- 说明：GitHub 托管 Mac 当前为全局容量紧张，任务可能排队约 15 分钟后被取消，需多次重试直到抢到机器。

## 回滚
若新装包后 SpringBoard 反复 respring 或进安全模式：卸载汉化包或还原 zh13 稳定版，主程序与原包 dylib 未改动。
