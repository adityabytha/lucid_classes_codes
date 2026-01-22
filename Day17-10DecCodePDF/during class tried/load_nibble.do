vlib work
vdel -all
vlib work

vlog load_nibble.v +acc -sv
vlog load_nibble_tb.v +acc

vsim work.tb
add wave -r *
run -all