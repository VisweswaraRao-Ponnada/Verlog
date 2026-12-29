vlib work
vlog jk_ff.v +acc
vlog jk_tb.v +acc 

vsim work.tb
add wave -r /*
run -all
