vlib work
vdel -all
vlib work

vlog mod100_skip13.v +acc
vlog mod100_skip13_tb.v +acc

vsim work.tb
add wave -r *
run -all