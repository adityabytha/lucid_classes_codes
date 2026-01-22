vlib work
vdel -all
vlib work

vlog mahesh.v +acc
vlog mahesh_tb.v +acc

vsim work.tb
add wave -r *
log -r *
run -all