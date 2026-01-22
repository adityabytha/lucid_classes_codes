vlib work
vdel -all
vlib work

vlog latch_1.v +acc
vlog dlatch.v +acc
vlog dff.v +acc
vlog dff_tb.v +acc

vsim work.tb
add wave -r *
run -all