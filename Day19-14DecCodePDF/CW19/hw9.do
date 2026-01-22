vlib work
vdel -all
vlib work

vlog hw9.v +acc -sv
vlog hw9_tb.v +acc

vsim work.tb
add wave -r *
run -all