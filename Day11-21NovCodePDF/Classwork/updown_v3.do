vlib work
vdel -all
vlib work

vlog updown_v3.v +acc -sv
vlog updown_v3_tb.v +acc

vsim work.tb
add wave -r *
run -all