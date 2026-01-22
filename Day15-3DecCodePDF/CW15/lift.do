vlib work
vdel -all
vlib work

vlog lift_kara_de.v +acc +define+V2 -sv
vlog lift_kara_de_tb.v +acc

vsim work.tb
add wave -r *
run -all