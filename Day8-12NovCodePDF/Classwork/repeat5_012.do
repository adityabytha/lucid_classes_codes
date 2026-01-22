vlib work
vdel -all
vlib work

vlog repeat5_012.v +acc
vlog repeat5_012_tb.v +acc

vsim work.tb
add wave -r *
run -all