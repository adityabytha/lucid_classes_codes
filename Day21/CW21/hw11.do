vlib work
vdel -all
vlib work

vlog hw11.v +acc +define+ANSIC
vlog hw11_hrs_min_secs_tb.v +define+M3
vsim tb

log -r *
add wave -r *
run -all