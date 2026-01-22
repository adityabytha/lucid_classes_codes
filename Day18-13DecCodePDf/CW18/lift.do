vlib work
vdel -all
vlib work

vlog lift_kara_de.v +acc -sv +define+V3
vlog lift_kara_de_tb.v +acc -sv

vsim work.tb
add wave -r *
log -r *
run -all