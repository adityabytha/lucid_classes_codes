vlib work
vdel -all
vlib work

vlog ss_v2.v
vlog ss_v2_tb.v

vsim work.tb
run -all