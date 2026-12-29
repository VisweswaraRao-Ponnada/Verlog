vlib work 

vlog t_ff.v +acc
vlog t_tb.v +acc

vsim work.tb
add wave -r /*
run -all