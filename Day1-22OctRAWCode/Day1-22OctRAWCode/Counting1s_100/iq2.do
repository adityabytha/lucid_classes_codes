vlib work
vdel -all
vlib work

vlog dff.v +acc
vlog iq2.v +acc
vlog iq2_tb.v +acc

vsim work.tb
add wave -r *
run -all