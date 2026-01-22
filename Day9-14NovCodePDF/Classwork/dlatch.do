vlib work
vdel -all
vlib work

vlog latch_1.v
vlog dlatch.v
vlog dlatch_tb.v

vsim work.tb
run -all