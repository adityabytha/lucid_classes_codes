vlib work
vdel -all
vlib work

vlog hw13.v +acc -sv
vlog hw13_tb.v +acc

vsim tb
log -r *
add wave -r *
#do wave.do
run -all