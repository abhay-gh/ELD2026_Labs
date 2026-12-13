# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct /home/abhay/Xilinx/ELD_Labs/08_HW_ARM_Processor/design_1_wrapper/platform.tcl
# 
# OR launch xsct and run below command.
# source /home/abhay/Xilinx/ELD_Labs/08_HW_ARM_Processor/design_1_wrapper/platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {design_1_wrapper}\
-hw {/home/abhay/Xilinx/ELD_Labs/08_HW_ARM_Processor/design_1_wrapper.xsa}\
-out {/home/abhay/Xilinx/ELD_Labs/08_HW_ARM_Processor}

platform write
domain create -name {standalone_ps7_cortexa9_0} -display-name {standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {hello_world}
platform generate -domains 
platform active {design_1_wrapper}
domain active {zynq_fsbl}
domain active {standalone_ps7_cortexa9_0}
platform generate -quick
platform generate
bsp reload
bsp reload
bsp reload
domain active {zynq_fsbl}
bsp reload
domain active {standalone_ps7_cortexa9_0}
bsp config stdout "ps7_uart_1"
bsp config stdin "ps7_uart_1"
bsp config stdout "ps7_coresight_comp_0"
bsp config stdin "ps7_coresight_comp_0"
bsp write
bsp reload
catch {bsp regenerate}
platform generate -domains standalone_ps7_cortexa9_0 
bsp reload
bsp write
platform generate -domains 
bsp config stdin "ps7_uart_1"
bsp config stdout "ps7_uart_1"
bsp write
bsp reload
catch {bsp regenerate}
platform generate -domains standalone_ps7_cortexa9_0 
bsp config stdin "ps7_coresight_comp_0"
bsp config stdout "ps7_coresight_comp_0"
bsp write
bsp reload
catch {bsp regenerate}
bsp reload
bsp config stdin "ps7_uart_1"
bsp config stdout "ps7_uart_1"
bsp write
bsp reload
catch {bsp regenerate}
platform generate -domains standalone_ps7_cortexa9_0 
bsp config stdin "ps7_coresight_comp_0"
bsp config stdout "ps7_coresight_comp_0"
bsp write
bsp reload
catch {bsp regenerate}
bsp write
platform generate -domains standalone_ps7_cortexa9_0 
platform active {design_1_wrapper}
