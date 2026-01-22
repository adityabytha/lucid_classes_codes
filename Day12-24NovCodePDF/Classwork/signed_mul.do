vlib work
vdel -all
vlib work

vlog signed_mul.v +define+M1
vlog signed_mul_tb.v 

vsim work.tb
run -all