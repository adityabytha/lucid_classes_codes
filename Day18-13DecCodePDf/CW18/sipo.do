vlib work
vdel -all
vlib work

vlog mahesh2.v +acc
vlog sipo.v +acc +define+V3
vlog sipo_tb.v +acc

vsim tb
add wave -r *
log -r *

run -all