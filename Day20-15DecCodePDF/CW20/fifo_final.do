vlib work
vdel -all
vlib work

vlog fifo_final.v -sv +acc
vlog fifo_final_tb.v -sv +acc

vsim tb
log -r *
add wave -r *
run -all
