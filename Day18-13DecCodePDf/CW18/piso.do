vlib work
vdel -all
vlib work

vlog mahesh2.v +acc
vlog piso.v +acc +define+V2
vlog piso_tb.v +acc

vsim tb
add wave -r *
log -r *
run -all