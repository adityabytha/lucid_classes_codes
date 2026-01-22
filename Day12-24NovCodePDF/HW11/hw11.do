vlib work
vdel -all
vlib work

vlog hw11.v +acc
vlog hw11_tb.v +acc

vsim tb
add wave -r *
run -all