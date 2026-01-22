vlib work
vdel -all
vlib work

vlog latch_1.v
vlog latch_wm1.v
vlog latch_wm1_tb.v

vsim work.tb
run -all