#******************************************************************************
# Copyright (C) 2020-2022 Xilinx, Inc. All rights reserved.
# Copyright (C) 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
# SPDX-License-Identifier: MIT
#******************************************************************************
import vitis
import argparse
import os

print("Platform generation")
parser = argparse.ArgumentParser()
parser.add_argument("--xsa_path", type=str, dest="xsa_path")
parser.add_argument("--platform_name", type=str, dest="platform_name")
parser.add_argument("--platform_out", type=str, dest="platform_out")

args = parser.parse_args()
xsa_path=args.xsa_path
platform_name=args.platform_name
platform_out=args.platform_out
print('args',args)
import vitis
client = vitis.create_client()
client.update_workspace(path=platform_out)

platform = client.create_platform_component(name = platform_name,hw_design = xsa_path, no_boot_bsp = True,generate_dtb = False, architecture = "64-bit",desc = " A base platform targeting kv260 kria SOM" )

platform = client.get_component(name = platform_name)

# linux domain only since kv260 is non-aie platforms
domain = platform.add_domain(cpu = "psu_cortexa53",os = "linux",name = "xrt",display_name = "xrt",generate_dtb = False)
domain = platform.get_domain(name="xrt")  

status = domain.generate_bif()
status = platform.build(export_sdt=False)

