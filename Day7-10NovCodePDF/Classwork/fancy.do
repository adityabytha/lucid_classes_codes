vlib work
vdel -all
vlib work

vlog fancy.v +acc
vlog fancy_tb.v +acc

vsim work.tb
add wave -r *
run -all