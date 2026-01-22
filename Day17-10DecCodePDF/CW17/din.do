vlib work
vdel -all
vlib work

vlog din4_dout4.v +acc -sv
vlog din4_dout8.v +acc -sv +define+V1
vlog din4_dout8_tb.v +acc

vsim work.tb
add wave -r *
run -all