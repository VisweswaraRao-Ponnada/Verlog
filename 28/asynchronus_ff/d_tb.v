module tb();
reg d,clk,reset;
wire q;
wire qbar;

d_ff dut(q,qbar,d,clk,reset);
always #5 clk =~clk;
initial begin
$monitor("time=%0t,reset=%b,clk=%d,d=%b,q=%b,qbar=%b",$time,reset,clk,d,q,qbar);
clk=0;
d=0; reset=0; #5;

d=0; reset=1; #10;

d=1; reset=1; #10;

reset=0; #5;

$finish;
end
endmodule