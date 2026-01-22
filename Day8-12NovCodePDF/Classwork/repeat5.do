vlib work
vdel -all
vlib work

vlog repeat5.v +acc
vlog repeat5_tb.v +acc

vsim work.tb
add wave -r *
run -all