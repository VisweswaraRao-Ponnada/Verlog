module tb();

reg d,clk,reset;
wire  q;
wire qbar;

sr_to_d dut(q,qbar,clk,reset,d);
always #5 clk = ~clk;
initial begin
$monitor("time=%0t,reset=%b,clk=%b,d=%b,q=%b,qbar=%b",$time,reset,clk,d,q,qbar);
clk=0;
d=0; reset=0; #10;

d=0; reset=1; #10;

d=1; reset=1; #10;

reset=0; #5;

$finish; #1;
end
endmodule