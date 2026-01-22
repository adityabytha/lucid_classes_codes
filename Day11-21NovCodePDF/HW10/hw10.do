vlib work
vdel -all
vlib work

vlog hw10.v +acc -sv
vlog hw10_tb.v +acc

vsim tb
add wave -r *
run -all