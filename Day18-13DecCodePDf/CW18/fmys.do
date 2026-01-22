vlib work
vdel -all
vlib work

vlog fmys.v +define+V3
vlog fmys_tb.v

vsim work.tb
run -all