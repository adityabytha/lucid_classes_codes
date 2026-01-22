vlib work
vdel -all
vlib work

vlog hw12.v +acc
vlog hw12_tb.v +acc

vsim tb
log -r *
add wave -r *
#do wave.do
run -all