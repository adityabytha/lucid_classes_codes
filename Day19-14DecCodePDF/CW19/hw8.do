vlib work
vdel -all
vlib work

vlog hw8.v +acc
vlog hw8_tb.v +acc

vsim work.tb
add wave -r *
run -all