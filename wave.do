onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group TB /AXI4_Lite_tb/ADDRESS_WIDTH
add wave -noupdate -expand -group TB /AXI4_Lite_tb/DATA_BUS_WIDTH
add wave -noupdate -expand -group TB /AXI4_Lite_tb/Target_Address_In_tb
add wave -noupdate -expand -group TB /AXI4_Lite_tb/Data_In_tb
add wave -noupdate -expand -group TB /AXI4_Lite_tb/Start_Read_tb
add wave -noupdate -expand -group TB /AXI4_Lite_tb/Start_Write_tb
add wave -noupdate -expand -group TB /AXI4_Lite_tb/ACLK_tb
add wave -noupdate -expand -group TB /AXI4_Lite_tb/ARESETN_tb
add wave -noupdate -expand -group TB /AXI4_Lite_tb/Data_Out_tb
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/ADDRESS_WIDTH
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/DATA_BUS_WIDTH
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Target_Address_In
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Data_In
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Start_Read
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Start_Write
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/ACLK
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/ARESETN
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_ARADDR
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_ARCACHE
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_ARPROT
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_ARVALID
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/S_ARREADY
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/S_RDATA
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/S_RRESP
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/S_RVALID
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_RREADY
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_RDATA
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_AWADDR
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_AWCACHE
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_AWPROT
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_AWVALID
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/S_AWREADY
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_WDATA
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_WSTRB
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_WVALID
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/S_WREADY
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/S_BRESP
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/S_BVALID
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_BREADY
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_Current_State
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/M_Next_State
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Timeout_counter
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Next_Count
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Start_Timeout_counter
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Timeout
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Data_Out
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Target_Address_In_Reg
add wave -noupdate -expand -group MASTER /AXI4_Lite_tb/DUT/Master/Data_In_Reg
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/ADDRESS_WIDTH
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/DATA_BUS_WIDTH
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/ACLK
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/ARESETN
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_ARADDR
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_ARCACHE
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_ARPROT
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_ARVALID
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_ARREADY
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_RDATA
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_RRESP
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_RVALID
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_RREADY
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_AWADDR
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_AWCACHE
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_AWPROT
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_AWVALID
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_AWREADY
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_WDATA
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_WSTRB
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_WVALID
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_WREADY
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_BRESP
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_BVALID
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/M_BREADY
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/MEM
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_ARADDR
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_Current_State
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/S_Next_State
add wave -noupdate -expand -group SLAVE /AXI4_Lite_tb/DUT/Slave/i
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {25 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {664 ns}
