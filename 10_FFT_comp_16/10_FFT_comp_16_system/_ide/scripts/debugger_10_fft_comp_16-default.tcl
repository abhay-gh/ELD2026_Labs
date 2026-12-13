# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: /home/abhay/Xilinx/ELD_Labs/10_FFT_comp_16/10_FFT_comp_16_system/_ide/scripts/debugger_10_fft_comp_16-default.tcl
# 
# 
# Usage with xsct:
# In an external shell use the below command and launch symbol server.
# symbol_server -S -s tcp::1534
# To debug using xsct, launch xsct and run below command
# source /home/abhay/Xilinx/ELD_Labs/10_FFT_comp_16/10_FFT_comp_16_system/_ide/scripts/debugger_10_fft_comp_16-default.tcl
# 
connect -path [list tcp::1534 tcp:192.168.224.251:52190]
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zybo Z7 210351A77B93A" && level==0 && jtag_device_ctx=="jsn-Zybo Z7-210351A77B93A-13722093-0"}
fpga -file /home/abhay/Xilinx/ELD_Labs/10_FFT_comp_16/10_FFT_comp_16/_ide/bitstream/fft_16_design_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw /home/abhay/Xilinx/ELD_Labs/10_FFT_comp_16/fft_16_design_wrapper/export/fft_16_design_wrapper/hw/fft_16_design_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source /home/abhay/Xilinx/ELD_Labs/10_FFT_comp_16/10_FFT_comp_16/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow /home/abhay/Xilinx/ELD_Labs/10_FFT_comp_16/10_FFT_comp_16/Debug/10_FFT_comp_16.elf
configparams force-mem-access 0
bpadd -addr &main
