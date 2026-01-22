vlib work
vdel -all
vlib work

vlog penta_ha.v
vlog penta_ha_tb.v

vsim work.tb
run -all