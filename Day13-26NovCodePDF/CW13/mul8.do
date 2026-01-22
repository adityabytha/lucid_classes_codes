vlib work
vdel -all
vlib work

vlog ha.v +define+DFLOW
vlog fa.v
vlog four.v
vlog five.v
vlog six.v
vlog seven.v
vlog eight.v
vlog nine.v
vlog ten.v
vlog mul4.v
vlog mul8.v +define+DIRECT_MUL8
vlog mul8_tb.v
#vlog mul8_tb2.v

vsim work.tb
run -all