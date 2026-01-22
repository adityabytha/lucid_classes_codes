vlib work
vdel -all
vlib work

vlog repeat10_10.v +acc
vlog repeat10_10_tb.v +acc

vsim work.tb
add wave -r *
run -all