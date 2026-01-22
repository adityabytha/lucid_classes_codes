vlib work
vdel -all
vlib work

vlog todtom.v
vlog toddat.v
vlog toddat_tb.v

vsim work.tb
run -all