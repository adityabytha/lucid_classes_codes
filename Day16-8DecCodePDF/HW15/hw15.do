vlib work
vdel -all
vlib work

vlog hw15.v +acc -sv
vlog hw15_tb.v +acc

vsim work.tb
add wave -r *

run -all