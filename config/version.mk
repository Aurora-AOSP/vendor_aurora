PRODUCT_VERSION_MAJOR = 17
PRODUCT_VERSION_MINOR = 0

# Increase EVO Version with each major release.
AURORA_VERSION_BASE := 1.1
AURORA_BUILD_TYPE ?= Unofficial

ifeq ($(AURORA_BUILD_TYPE),Official)
else ifeq ($(AURORA_BUILD_TYPE),Unofficial)
else
$(error AURORA_BUILD_TYPE must be Official or Unofficial. Current value: $(AURORA_BUILD_TYPE))
endif

ifeq ($(WITH_GMS),true)
AURORA_VERSION := $(AURORA_VERSION_BASE)
else
AURORA_VERSION := $(AURORA_VERSION_BASE)-Vanilla
endif

# Internal version
LINEAGE_VERSION := Aurora-AOSP-$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(shell date +%Y%m%d)-$(LINEAGE_BUILD)-$(AURORA_VERSION)-$(AURORA_BUILD_TYPE)

# Display version
LINEAGE_DISPLAY_VERSION := v$(AURORA_VERSION)-$(shell date +%Y%m%d)

# Evolution X version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.evolution.build.type=$(AURORA_BUILD_TYPE) \
    ro.evolution.build.version=$(LINEAGE_VERSION) \
    ro.evolution.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.evolution.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.modversion=$(AURORA_VERSION)
