vlib work
vdel -all
vlib work

vlog mahesh2.v +acc
vlog mahesh2_tb.v +acc

vsim work.tb
add wave -r *
log -r *
run -all