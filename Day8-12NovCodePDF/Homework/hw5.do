vlib work
vdel -all
vlib work

vlog hw5.v +acc
vlog hw5_tb.v +acc

vsim work.tb
add wave -r *
run -all