vlib work
vdel -all
vlib work

vlog hw13.v +acc -sv
vlog hw13_tb.v +acc

vsim tb
add wave -r *
run -all