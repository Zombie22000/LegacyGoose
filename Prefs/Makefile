include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = LegacyGoose

LegacyGoose_FILES = $(wildcard *.m) $(wildcard *.mm)
LegacyGoose_INSTALL_PATH = /Library/PreferenceBundles
LegacyGoose_FRAMEWORKS = UIKit
LegacyGoose_LIBRARIES = substrate
LegacyGoose_PRIVATE_FRAMEWORKS = Preferences
LegacyGoose_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/bundle.mk

internal-stage::
	$(ECHO_NOTHING)mkdir -p $(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences$(ECHO_END)
	$(ECHO_NOTHING)cp entry.plist $(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences/LegacyGoose.plist$(ECHO_END)
