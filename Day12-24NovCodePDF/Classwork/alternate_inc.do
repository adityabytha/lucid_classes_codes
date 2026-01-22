vlib work
vdel -all
vlib work

vlog alternate_inc.v +acc +define+SV -sv
vlog alternate_inc_tb.v +acc

vsim work.tb
add wave -r *
run -all