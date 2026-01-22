vlib work
vdel -all
vlib work

vlog homework.v -sv +acc
vlog homework_tb.v +acc

vsim work.tb
add wave -r *
#do wave.do
run -all