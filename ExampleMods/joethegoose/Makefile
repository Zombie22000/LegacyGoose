INSTALL_TARGET_PROCESSES = SpringBoard

ARCHS = armv7 arm64
TARGET = iphone:clang:12.4:6.0

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = JoeTheGoose
JoeTheGoose_FILES = PXJoeTheGooseMod.m
JoeTheGoose_CFLAGS = -I../../Template -fobjc-arc
JoeTheGoose_INSTALL_PATH = /Library/LegacyGoose/Mods
JoeTheGoose_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/bundle.mk
