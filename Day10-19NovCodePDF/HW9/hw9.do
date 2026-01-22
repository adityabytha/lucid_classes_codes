vlib work
vdel -all
vlib work

vlog hw9.v +acc
vlog hw9_tb.v +acc

vsim work.tb
add wave -r *
run -all