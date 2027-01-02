vlib work

vlog sr_to_dff.v 
vlog sr_to_dTB.v 
vlog sr_ff.v 

vsim work.tb 
add wave -r /*
run -all