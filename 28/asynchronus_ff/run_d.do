vlib work

vlog d_tb.v +acc
vlog d_ff.v +acc

vsim work.tb
add wave -r /*
run -all
