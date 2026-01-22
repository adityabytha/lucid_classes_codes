vlib work
vdel -all
vlib work

vlog nor_latch.v
vlog hw6.v
vlog hw6_tb.v

vsim work.tb
run -all