module tb();
reg s,r,clk,reset;
wire q;
wire qbar;

sr_ff dut(q,s,r,clk,qbar,reset);
initial begin
$monitor("reset=%b,s=%b,r=%b,q=%b,qbar=%b",reset,s,r,q,qbar);

reset=1;clk=1; s=0; r=0; #5;
reset=0;clk=1; s=0; r=0; #5;
reset=0;clk=1; s=0; r=1; #5;
reset=0;clk=1; s=1; r=0; #5;
reset=0;clk=1; s=1; r=1; #5;
end
endmodule 
