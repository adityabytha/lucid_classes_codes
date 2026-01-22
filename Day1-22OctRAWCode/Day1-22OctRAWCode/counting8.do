vlib work
vdel -all
vlib work

vlog mux.v
vlog mux4.v
vlog fa.v
vlog add4.v
vlog obp.v
vlog counting1s.v
vlog counting1s_tb.v

vsim work.tb
run -all