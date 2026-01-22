vlib work
vdel -all
vlib work

vlog ha.v +define+DFLOW
vlog fa.v
vlog four.v
vlog five.v
vlog mul4.v
vlog mul4_tb.v

vsim work.tb
run -all