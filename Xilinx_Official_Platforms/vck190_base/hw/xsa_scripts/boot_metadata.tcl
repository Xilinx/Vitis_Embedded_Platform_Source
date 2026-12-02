#******************************************************************************
# Copyright (C) 2020-2022 Xilinx, Inc. All rights reserved.
# Copyright (C) 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
# SPDX-License-Identifier: MIT
#******************************************************************************
################################################################



## clone EDF_BOOT_COMP (or use user-provided EDF_BOOT_COMP dir from make)

set metadata_dir ../metadata_extracted
set boot_bin_extracted_path ../../bma_component/soc-prebuilt-firmware/vck190-versal/


#copy boot.bin-extracted from git clone to metadata_extracted to generate BOOT.BIN out of v++ -p generated system.dtb and boot.pdi
file copy -force $boot_bin_extracted_path $metadata_dir
#remove a leftover boot.bin-extracted, otherwise "file rename" would nest the new copy inside it and the old files would be zipped
file delete -force $metadata_dir/boot.bin-extracted
file rename $metadata_dir/vck190-versal/ $metadata_dir/boot.bin-extracted/

file delete -force ../../bma_component/soc-prebuilt-firmware/

#zip metadata_extracted into metadata.bma
set folder "../metadata_extracted"
exec sh -c "cd $folder && zip -r ../metadata.bma ."
