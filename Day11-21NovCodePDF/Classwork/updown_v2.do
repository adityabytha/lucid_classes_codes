vlib work
vdel -all
vlib work

vlog updown_v2.v +acc +define+SV -sv
vlog updown_v2_tb.v +acc

vsim work.tb
add wave -r *
run -all