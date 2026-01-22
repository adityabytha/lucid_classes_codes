vlib work
vdel -all
vlib work

vlog updown_v1_nostate.v +acc
vlog updown_v1_nostate_tb.v +acc

vsim work.tb
add wave -r *
run -all