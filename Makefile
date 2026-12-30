ARCHS = arm64
TARGET = iphone:clang:latest:14.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = MyPopup
MyPopup_FILES = Tweak.xm
MyPopup_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
