vlib work
vdel -all
vlib work

vlog hw14.v -sv +acc
vlog hw14_tb.v +acc

vsim tb
add wave -r *
run -all