vlib work
vdel -all
vlib work


vlog mynot.v
vlog myand.v
vlog mynand.v
vlog myxor.v
vlog ha.v +define+TRANSISTOR
vlog fa.v
vlog four.v
vlog five.v
vlog mul4.v +define+TRANSISTOR
vlog mul4_tb.v

vsim work.tb
run -all