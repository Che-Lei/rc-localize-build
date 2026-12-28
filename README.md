# RemoteCompanion 汉化注入库 —— 云端编译工程

## 结构
- `Makefile`：Theos 工程定义，arm64 + arm64e 双切片，rootless 方案。
- `RCCompanionLocalize.plist`：注入进程过滤（RemoteCompanion / SpringBoard / camera / UIKit / assistivetouchd）。
- `.github/workflows/build.yml`：macos-14 Actions 工作流，编译前下载 `src/hook.c`、`src/dict.h`，编译双切片并上传构件。
- `splice_deb.sh`：把新编译的 fat dylib 替换进 zh13 基线 deb。

## 构建
推送到 main 后 Actions 自动在 macos-14 runner 上编译；构件 `rc-localize` 内含 `.theos/obj/**/RCCompanionLocalize.dylib` 与 `packages/*.deb`。

## 回滚
若新装包后 SpringBoard 反复 respring 或进安全模式：卸载汉化包或还原 zh13 稳定版，主程序与原包 dylib 未改动。
