# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct /home/abhay/Xilinx/ELD_Labs/12_FFT_Recipr/12_FFT_Recipr_pl/platform.tcl
# 
# OR launch xsct and run below command.
# source /home/abhay/Xilinx/ELD_Labs/12_FFT_Recipr/12_FFT_Recipr_pl/platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {12_FFT_Recipr_pl}\
-hw {/home/abhay/Xilinx/ELD_Labs/12_FFT_Recipr/12_FFT_Recipr_pl.xsa}\
-out {/home/abhay/Xilinx/ELD_Labs/12_FFT_Recipr}

platform write
domain create -name {standalone_ps7_cortexa9_0} -display-name {standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {12_FFT_Recipr_pl}
domain active {zynq_fsbl}
domain active {standalone_ps7_cortexa9_0}
platform generate -quick
bsp reload
bsp config sleep_timer "none"
bsp config stdin "ps7_coresight_comp_0"
bsp config stdout "ps7_uart_1"
bsp reload
bsp config stdin "ps7_coresight_comp_0"
bsp config stdout "ps7_coresight_comp_0"
bsp write
bsp reload
catch {bsp regenerate}
platform generate
