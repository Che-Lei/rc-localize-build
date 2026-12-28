# RemoteCompanion 汉化注入 dylib —— Theos 工程
# 在 macOS（Xcode/Apple clang）上编译，同时产出 arm64 + arm64e 双切片。
TARGET := iphone:clang:latest:14.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME ?= rootless

TWEAK_NAME = RCCompanionLocalize

RCCompanionLocalize_FILES = src/hook.c
# 保留类元数据指针不做 PAC 签名，与上游 RemoteCommand 一致，避免 A12+ 加载崩溃
RCCompanionLocalize_CFLAGS  = -fno-ptrauth-objc-class-ro
RCCompanionLocalize_CFLAGS += -Wno-unused-function -Wno-unused-variable -Wno-deprecated-declarations
RCCompanionLocalize_FRAMEWORKS = UIKit CoreGraphics CoreNFC

include $(THEOS)/makefiles/common.mk
include $(THEOS)/makefiles/tweak.mk
