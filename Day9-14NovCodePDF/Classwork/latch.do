vlib work
vdel -all
vlib work

vlog latch.v
vlog latch_tb.v

vsim work.tb
run -all