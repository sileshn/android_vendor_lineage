LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := Changelog.txt
LOCAL_MODULE_CLASS := ETC
CHANGELOG_FILE := $(local-generated-sources-dir)/Changelog.txt
CHANGELOG_SCRIPT := vendor/lineage/tools/changelog

# Generate at makefile-parse time. kati re-runs $(shell) commands on every
# build and regenerates the ninja file when their output changes, so the
# checksum below makes the build notice a new changelog. A normal rule can't
# be forced here: kati rejects a real file depending on a PHONY target.
$(info Generating Changelog)
CHANGELOG_STAMP := $(shell mkdir -p $(dir $(CHANGELOG_FILE)) && \
    $(CHANGELOG_SCRIPT) $(CHANGELOG_FILE) && cksum < $(CHANGELOG_FILE))

LOCAL_PREBUILT_MODULE_FILE := $(CHANGELOG_FILE)
include $(BUILD_PREBUILT)
