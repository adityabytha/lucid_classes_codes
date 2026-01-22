vlib work
vdel -all
vlib work

vlog mux.v
vlog mux2x1_2bit.v
vlog fmys.v
vlog lab.v

vsim work.lab
run -all	