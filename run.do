vlib work
vlog -f src_files.list +cover -covercells
vsim -voptargs=+acc work.AXI4_Lite_tb
do wave.do
run -all