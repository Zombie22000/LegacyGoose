ARCHS = armv7 arm64
TARGET = iphone:clang:12.4:6.0
CFLAGS = -fobjc-arc
OBJCFLAGS = -fobjc-arc

INSTALL_TARGET_PROCESSES = SpringBoard
export TARGET ARCHS CFLAGS OBJCFLAGS

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LegacyGoose

LegacyGoose_FRAMEWORKS = UIKit Foundation
LegacyGoose_FILES = Tweak.xm $(wildcard Goose/*.mm)
LegacyGoose_CFLAGS = -fobjc-arc -I. -include macros.h -ferror-limit=0

include $(THEOS_MAKE_PATH)/tweak.mk

before-package::
	find "$(THEOS_STAGING_DIR)" -type d -exec chmod 0755 {} +
	find "$(THEOS_STAGING_DIR)" -type f -exec chmod 0644 {} +
	chmod 0755 "$(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries/LegacyGoose.dylib"
	chmod 0755 "$(THEOS_STAGING_DIR)/Library/PreferenceBundles/LegacyGoose.bundle/LegacyGoose"
	chmod -R 0755 "$(THEOS_STAGING_DIR)/DEBIAN"

internal-stage::
	mkdir -p layout/DEBIAN
	echo "interest /Library/LegacyGoose/Mods" > layout/DEBIAN/triggers
	cp -pv postinst.rootful layout/DEBIAN/postinst
	find layout/Library -type d -exec chmod 0755 {} +
	find layout/Library -type f -exec chmod 0644 {} +
	chmod -R 0755 layout/DEBIAN

SUBPROJECTS += Prefs
include $(THEOS_MAKE_PATH)/aggregate.mk
