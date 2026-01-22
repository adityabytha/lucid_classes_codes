vlib work
vdel -all
vlib work

vlog mod5_again.v +acc
vlog mod5_tb.v +acc

vsim work.tb
add wave -r *
run -all