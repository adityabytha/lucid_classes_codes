vlib work
vdel -all
vlib work

vlog fa.v
vlog add7.v
vlog mux.v
vlog mux7.v

vlog obp.v
vlog counting1s.v
vlog counting1s_tb.v

vsim work.tb
run -all