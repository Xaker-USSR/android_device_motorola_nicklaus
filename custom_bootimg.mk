# Use the known-good kernel/ramdisk (from b84715ea build) for boot.img.
# A full kernel rebuild from the current tree produces a boot.img that fails
# to probe the FTS touchscreen and the battery fuel gauge, so pin it here until
# that kernel regression is found. This runs after mkbootimg's normal recipe is
# skipped via BOARD_CUSTOM_BOOTIMG_MK, so every `mka bacon` produces a zip that
# is immediately flashable (no manual boot.img reflash afterwards).
INSTALLED_BOOTIMAGE_TARGET := $(PRODUCT_OUT)/boot.img
$(INSTALLED_BOOTIMAGE_TARGET):
	$(hide) mkdir -p $(dir $@)
	$(hide) cp device/motorola/nicklaus/prebuilt/boot_good.img $@
