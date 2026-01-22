vlib work
vdel -all
vlib work

vlog signed_sub_final.v
vlog signed_sub_final_tb.v

vsim tb
run -all