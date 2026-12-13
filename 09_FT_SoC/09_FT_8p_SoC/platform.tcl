# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct /home/abhay/Xilinx/ELD_Labs/09_FT_SoC/09_FT_8p_SoC/platform.tcl
# 
# OR launch xsct and run below command.
# source /home/abhay/Xilinx/ELD_Labs/09_FT_SoC/09_FT_8p_SoC/platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {09_FT_8p_SoC}\
-hw {/home/abhay/Xilinx/ELD_Labs/09_FT_SoC/09_FT_8p_SoC.xsa}\
-out {/home/abhay/Xilinx/ELD_Labs/09_FT_SoC}

platform write
domain create -name {standalone_ps7_cortexa9_0} -display-name {standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {09_FT_8p_SoC}
domain active {zynq_fsbl}
domain active {standalone_ps7_cortexa9_0}
platform generate -quick
