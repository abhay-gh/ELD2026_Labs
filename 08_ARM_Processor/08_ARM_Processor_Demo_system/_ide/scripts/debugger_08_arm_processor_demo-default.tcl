# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: /home/abhay/Xilinx/ELD_Labs/08_ARM_Processor/08_ARM_Processor_Demo_system/_ide/scripts/debugger_08_arm_processor_demo-default.tcl
# 
# 
# Usage with xsct:
# In an external shell use the below command and launch symbol server.
# symbol_server -S -s tcp::1534
# To debug using xsct, launch xsct and run below command
# source /home/abhay/Xilinx/ELD_Labs/08_ARM_Processor/08_ARM_Processor_Demo_system/_ide/scripts/debugger_08_arm_processor_demo-default.tcl
# 
connect -path [list tcp::1534 tcp:192.168.224.251:61714]
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw /home/abhay/Xilinx/ELD_Labs/08_ARM_Processor/design_1_wrapper/export/design_1_wrapper/hw/design_1_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source /home/abhay/Xilinx/ELD_Labs/08_ARM_Processor/08_ARM_Processor_Demo/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow /home/abhay/Xilinx/ELD_Labs/08_ARM_Processor/08_ARM_Processor_Demo/Debug/08_ARM_Processor_Demo.elf
configparams force-mem-access 0
bpadd -addr &main
