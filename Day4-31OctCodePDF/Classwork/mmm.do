vlib work
vdel -all
vlib work

vlog mm.v
vlog max_mid_min.v
vlog max_mid_min_tb.v

vsim work.tb
run -all