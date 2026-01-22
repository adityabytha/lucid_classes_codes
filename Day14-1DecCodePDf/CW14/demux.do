vlib work
vdel -all
vlib work

vlog demux.v +define+POPULAR
vlog demux_tb.v

vsim work.tb
run -all