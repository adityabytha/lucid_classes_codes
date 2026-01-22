vlib work
vdel -all
vlib work

vlog hw12.v +acc
vlog hw12_tb.v +acc

vsim tb
add wave -r *
run -all