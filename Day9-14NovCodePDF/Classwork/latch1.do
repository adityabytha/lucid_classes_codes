vlib work
vdel -all
vlib work

vlog latch_1.v
vlog latch_tb.v

vsim work.tb
run -all