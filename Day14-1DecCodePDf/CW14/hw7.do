vlib work
vdel -all
vlib work

vlog hw7.v +acc
vlog hw7_tb.v +acc

vsim work.tb
add wave -r *
run -all