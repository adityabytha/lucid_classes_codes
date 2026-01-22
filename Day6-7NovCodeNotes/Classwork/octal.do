vlib work
vdel -all
vlib work

vlog octal_ha.v
vlog octal_ha_tb.v

vsim work.tb
run -all