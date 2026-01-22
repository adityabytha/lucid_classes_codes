vlib work
vdel -all
vlib work

vlog hw17.v -sv +acc
vlog hw17_tb.v +acc

vsim tb
add wave -r *
run -all