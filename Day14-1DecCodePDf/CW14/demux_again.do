vlib work
vdel -all
vlib work

vlog demux_again.v
vlog demux_again_tb.v

vsim work.tb
run -all