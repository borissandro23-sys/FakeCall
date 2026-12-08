TARGET := iphone:clang:latest:15.0
ARCHS := arm64
THEOS_PACKAGE_SCHEME := rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := FakeCall15
FakeCall15_FILES := Tweak.xm
FakeCall15_CFLAGS := -fobjc-arc
FakeCall15_FRAMEWORKS := Foundation

include $(THEOS_MAKE_PATH)/tweak.mk

after-install::
	@echo "FakeCall15 installed. Restart SpringBoard to load the tweak."
