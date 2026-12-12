INSTALL_TARGET_PROCESSES = SpringBoard

ARCHS = armv7 arm64
TARGET = iphone:clang:12.4:6.0

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = ColorfulGoose
ColorfulGoose_FILES = PXColorfulGoose.m
ColorfulGoose_CFLAGS = -I../../Template -fobjc-arc
ColorfulGoose_INSTALL_PATH = /Library/LegacyGoose/Mods
ColorfulGoose_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/bundle.mk
