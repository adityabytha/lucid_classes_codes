vlib work
vdel -all
vlib work

vlog hw4.v +acc
vlog hw4_tb.v +acc

vsim work.tb
add wave -r *
run -all