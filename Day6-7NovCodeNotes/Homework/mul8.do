vlib work
vdel -all
vlib work


vlog ha.v +define+STRUCTURAL
vlog fa.v
vlog four.v
vlog five.v
vlog six.v
vlog seven.v
vlog eight.v
vlog nine.v
vlog ten.v
vlog mul8.v +define+STRUCTURAL
vlog mul8_tb.v

vsim work.tb
run -all