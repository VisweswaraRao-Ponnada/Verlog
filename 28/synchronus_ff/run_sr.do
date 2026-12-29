vlib work
vlog sr_ff.v  +acc
vlog tb_sr.v  +acc

vsim work.tb
add wave -r /*
run -all

