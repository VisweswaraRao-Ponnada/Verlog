vlib work

vlog d_ff.v +acc
vlog d_tb.v +acc


vsim work tb.v 
add wave -r /*
run -all
