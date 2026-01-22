vlib work
vdel -all
vlib work

vlog fibbo.v +acc
vlog fibbo_tb.v +acc

vsim work.tb
add wave -r *
run -all