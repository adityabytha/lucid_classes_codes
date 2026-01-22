vlib work
vdel -all
vlib work

vlog sandwich.v +acc +define+BEH
vlog sandwich_tb.v +acc

vsim work.tb
add wave -r *
run -all