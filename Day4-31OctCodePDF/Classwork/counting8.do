vlib work
vdel -all
vlib work


vlog mux.v
vlog mux4.v
vlog ha.v
vlog fa.v
vlog add4.v
vlog obp.v
vlog counting8.v
vlog counting8_tb.v

vsim work.tb
run -all