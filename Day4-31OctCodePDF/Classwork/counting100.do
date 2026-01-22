vlib work
vdel -all
vlib work

vlog mux.v
vlog mux7.v
vlog ha.v
vlog fa.v
vlog add7.v
vlog obp100.v
vlog counting100.v
vlog counting100_tb.v


vsim work.tb
run -all