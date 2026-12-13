# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: /home/abhay/Xilinx/ELD_Labs/Endsem_alt/endsem_parallel_system/_ide/scripts/debugger_endsem_parallel-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source /home/abhay/Xilinx/ELD_Labs/Endsem_alt/endsem_parallel_system/_ide/scripts/debugger_endsem_parallel-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zybo Z7 210351A77B94A" && level==0 && jtag_device_ctx=="jsn-Zybo Z7-210351A77B94A-13722093-0"}
fpga -file /home/abhay/Xilinx/ELD_Labs/Endsem_alt/endsem_parallel/_ide/bitstream/endsem_parallel_arch.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw /home/abhay/Xilinx/ELD_Labs/Endsem_alt/endsem_parallel_comp/export/endsem_parallel_comp/hw/endsem_parallel_arch.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source /home/abhay/Xilinx/ELD_Labs/Endsem_alt/endsem_parallel/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow /home/abhay/Xilinx/ELD_Labs/Endsem_alt/endsem_parallel/Debug/endsem_parallel.elf
configparams force-mem-access 0
bpadd -addr &main
