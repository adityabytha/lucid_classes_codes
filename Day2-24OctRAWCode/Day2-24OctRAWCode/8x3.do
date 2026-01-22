vlib work
vdel -all
vlib work

vlog mux.v
vlog mux2x1_3bit.v
vlog 8x3.v
vlog 8x3_lab.v

vsim work.lab
run -all