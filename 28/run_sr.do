vlib work
vlog sr_ff.v  +acc
vlog sr_tb.v  +acc

vsim work.tb
add wave -r /*
run -all