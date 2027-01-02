vlib work

vlog d_to_jk.v +acc
vlog do_to_jk_tb.v +acc 
vlog d_ff.v  +acc

vsim work.tb 
add wave -r /* 
run -all

