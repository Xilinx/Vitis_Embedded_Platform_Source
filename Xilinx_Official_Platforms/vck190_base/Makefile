#******************************************************************************
# Copyright (C) 2020-2022 Xilinx, Inc. All rights reserved.
# Copyright (C) 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
# SPDX-License-Identifier: MIT
#******************************************************************************

include platform.mk

############################## Help Section ##############################
.PHONY: help

help::
	@echo 'Makefile Usage:'
	@echo ''
	@echo '  All the make commands install platform to "platform_repo/$(PLATFORM_NAME)/export/$(PLATFORM_NAME)"'
	@echo ''
	@echo '  make all'
	@echo '      Command used to generate platform with pre-built software components.'
	@echo ''
	@echo '  *************************************************************************************************************'
	@echo '  *                                                                                                           *'
	@echo '  *  Please download Prebuilt Image using the following URL :                                                 *'
	@echo '  *                                                                                                           *'
	@echo '  *  https://www.xilinx.com/support/download/index.html/content/xilinx/en/downloadNav/embedded-platforms.html *'
	@echo '  *                                                                                                           *'
	@echo '  *************************************************************************************************************'
	@echo ''
	@echo '  make all PRE_SYNTH=TRUE'
	@echo '      Command used to generate platform with pre-synth xsa and pre-built software components.'
	@echo '      By default, PRE_SYNTH=FALSE.'
	@echo ''
	@echo '  make platform'
	@echo '      Run these commands when XSA is already built in some other folder and no modifications are needed to it.'
	@echo '      XSA should point to $(PLATFORM_NAME).xsa file.'
	@echo ''
	@echo '  make all EDF_BOOT_COMP=<path/to/edf_boot_comp/dir>'
	@echo '      Optional. By default the EDF boot components (boot.bin-extracted) released by AMD are cloned from'
	@echo '      https://github.com/Xilinx/soc-prebuilt-firmware.git.'
	@echo '      Use EDF_BOOT_COMP to provide your own boot.bin-extracted directory instead, for example for custom'
	@echo '      platforms or custom EDF builds, if you do not want to use the EDF components shipped by AMD.'
	@echo '      The contents of the given directory replace the EDF_BOOT_COMP folder (soc-prebuilt-firmware) and nothing is cloned.'
	@echo ''
	@echo '  make clean '
	@echo '      Command to remove all the generated files.'
	@echo ''

.PHONY: all xsa platform package clean bma_comp

# clone EDF boot components; EDF_BOOT_COMP (optional) if user dont want to use AMD releases EDF components
bma_comp:
	./bma_component/bma_comp.sh $(if $(EDF_BOOT_COMP),--edf-boot-comp $(EDF_BOOT_COMP))

# bma_comp must finish before the XSA build, since hw/xsa_scripts/boot_metadata.tcl uses the cloned components
xsa: bma_comp
	$(MAKE) $(XSA)

$(XSA):
	$(MAKE) -C hw all


# package: create the platform from an existing XSA, without running bma_comp
package: $(XSA)

	@echo "INFO: Creating Platform $(PLATFORM_NAME)"
	vitis -s $(PLATFORM_SW_SRC)/generate_platform.py --platform_name $(PLATFORM_NAME) --xsa_path $(XSA)  --emu_xsa_path $(HW_EMU_XSA) --platform_out $(PLATFORM_DIR) 
	
	@if [ -d $(SW_DIR)/platform/filesystem ]; then cp -rf ${SW_DIR}/platform/filesystem $(PLATFORM_DIR)/${PLATFORM_NAME}/export/${PLATFORM_NAME}/sw/${PLATFORM_NAME}/xrt/; fi
	@echo "INFO: Checking created platforms:" && find . -name "*.xpfm"
	echo "Platform created:" && \
	find . -name "*.xpfm"


# platform: create the platform from an existing XSA, without running bma_comp
platform: package

# all: bma_comp (via xsa) must run before the XSA build, then create the platform
all: xsa
	$(MAKE) package

clean:
	$(MAKE) -C hw clean
	${RM} -r $(PLATFORM_DIR)

