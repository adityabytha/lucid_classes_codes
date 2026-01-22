vlib work
vdel -all
vlib work

vlog din4_dout4.v +acc -sv
vlog din4_dout4_tb.v +acc -sv

vsim work.tb
add wave -r *
run -all