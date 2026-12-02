#******************************************************************************
# Copyright (C) 2020-2022 Xilinx, Inc. All rights reserved.
# Copyright (C) 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
# SPDX-License-Identifier: MIT
#******************************************************************************
################################################################


## create hw_emu metadata directory
file mkdir ../hw_emu

## clone EDF_BOOT_COMP (or use user-provided EDF_BOOT_COMP dir from make)

set metadata_dir ../metadata_extracted
set boot_bin_extracted_path ../../bma_component/soc-prebuilt-firmware/vek385-versal_2ve_2vm/


#copy boot.bin-extracted from git clone to metadata_extracted to generate BOOT.BIN out of v++ -p generated system.dtb and boot.pdi
file copy -force $boot_bin_extracted_path $metadata_dir
#remove a leftover boot.bin-extracted, otherwise "file rename" would nest the new copy inside it and the old files would be zipped
file delete -force $metadata_dir/boot.bin-extracted
file rename $metadata_dir/vek385-versal_2ve_2vm/ $metadata_dir/boot.bin-extracted/

#create metadata_extracted_hw_emu for hw_emu
#remove a leftover metadata_extracted_hw_emu, otherwise "file copy" would nest metadata_extracted inside it and the old files would be zipped
file delete -force ../metadata_extracted_hw_emu
file copy -force ../metadata_extracted ../metadata_extracted_hw_emu/
file copy -force ../plmfw_hw_emu.elf ../metadata_extracted_hw_emu/boot.bin-extracted/plmfw.elf

file delete -force ../../bma_component/soc-prebuilt-firmware/

#zip metadata_extracted into metadata.bma
set folder "../metadata_extracted"
exec sh -c "cd $folder && zip -r ../metadata.bma ."

set folder "../metadata_extracted_hw_emu"

exec sh -c "cd $folder && zip -r ../hw_emu/metadata.bma ."
