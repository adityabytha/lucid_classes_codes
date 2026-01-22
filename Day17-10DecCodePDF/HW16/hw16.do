vlib work
vdel -all
vlib work

vlog hw16.v +acc -sv
vlog hw16_tb.v +acc 

vsim work.tb
add wave -r *
run -all