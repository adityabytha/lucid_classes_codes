vlib work
vdel -all
vlib work

vlog incdeccnt.v +acc
vlog incdeccnt_tb.v +acc

vsim work.tb
add wave -r *
run -all