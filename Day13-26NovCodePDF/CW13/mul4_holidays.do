vlib holidays

vlog ha.v +define+DFLOW -work holidays
vlog fa.v -work holidays
vlog four.v -work holidays
vlog five.v -work holidays
vlog mul4.v -work holidays
vlog mul4_tb.v -work holidays

vsim holidays.tb
run -all