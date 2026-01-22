vlib work
vdel -all
vlib work

vlog test.v +define+KABALI
vsim work.tb
run -all