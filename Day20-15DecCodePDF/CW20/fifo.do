vlib work
vdel -all
vlib work

vlog fifo.v -sv +acc +define+V2
vlog fifo_tb.v -sv +acc

vsim tb
log -r *
add wave -r *
run -all