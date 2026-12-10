#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

# AV
BOARD_USES_ADRENO := true
TARGET_USES_AOSP_FOR_AUDIO ?= false
TARGET_USES_QCOM_MM_AUDIO := true
TARGET_USES_ION := true

# Enable the legacy Qualcomm media extensions on MSM8953.
ifeq ($(TARGET_BOARD_PLATFORM),msm8953)
TARGET_USES_MEDIA_EXTENSIONS := true
endif

# Enable legacy 4.9 kernel header defaults.
ifeq ($(TARGET_KERNEL_VERSION),4.9)
TARGET_COMPILE_WITH_MSM_KERNEL ?= true
endif

# Default mount point symlinks to false
# since they are not used on 8998 and up
TARGET_MOUNT_POINTS_SYMLINKS ?= false

# SEPolicy
ifneq ($(TARGET_EXCLUDE_QCOM_SEPOLICY),true)
ifeq ($(TARGET_BOARD_PLATFORM),msm8953)
include device/qcom/sepolicy/SEPolicy.mk
else
include device/qcom/sepolicy_vndr/SEPolicy.mk
endif
include device/qcom/common/sepolicy/SEPolicy.mk
endif # Exclude QCOM SEPolicy
