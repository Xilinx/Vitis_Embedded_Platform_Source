#******************************************************************************
# Copyright (C) 2020-2022 Xilinx, Inc. All rights reserved.
# Copyright (C) 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
# SPDX-License-Identifier: MIT
#******************************************************************************
.EXPORT_ALL_VARIABLES:

#tools
VIVADO  = $(XILINX_VIVADO)/bin/vivado

#platform specific
PLATFORM = vck190_base
BOARD    = versal-vck190-rev1.1-x-ebm-01-reva

#versioning
VER              ?= 202620.1

#common
TOP_DIR         ?= $(shell readlink -f .)

#hw related
XSA_DIR         ?= $(TOP_DIR)/hw/build
XSA             ?= $(XSA_DIR)/hw.xsa
HW_EMU_XSA      ?= $(XSA_DIR)/hw_emu/hw_emu.xsa
PRE_SYNTH       ?= FALSE

#sw related
SW_DIR           = $(TOP_DIR)/sw/build

#platform related
PLATFORM_NAME    = $(PLATFORM)
PLATFORM_SW_SRC  = $(TOP_DIR)/platform
PLATFORM_DIR      = $(TOP_DIR)/platform_repo

#flow related

#Absolute paths
# Getting Absolute paths
ifneq ("$(wildcard $(XSA))","")
  XSA_ABS ?= $(realpath $(XSA))
  override XSA := $(realpath $(XSA_ABS))
endif

#common targets
check-vitis:
ifeq ($(XILINX_VITIS),)
	$(error ERROR: 'XILINX_VITIS' variable not set, please set correctly and rerun)
endif

