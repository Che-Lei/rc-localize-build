#!/bin/sh
# 用新编译的 fat 汉化 dylib 替换既有 zh13 deb 里的同名 dylib（主目录 + pkgmirror 双份）。
# 用法: ./splice_deb.sh 源包.deb 新编译的RCCompanionLocalize.dylib 输出包.deb
set -eu
SRC_DEB="$1"
NEW_DYLIB="$2"
OUT_DEB="$3"

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

dpkg-deb -x "$SRC_DEB" "$WORK"
find "$WORK" -name RCCompanionLocalize.dylib -exec cp "$NEW_DYLIB" {} \;

# 保留符号链接与 plist 不动；只替换 dylib 实体。
dpkg-deb -b "$WORK" "$OUT_DEB"
echo "已生成: $OUT_DEB"
