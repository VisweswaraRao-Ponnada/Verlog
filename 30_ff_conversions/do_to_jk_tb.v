module tb();

reg d,clk,reset;
wire q;
wire qbar;

d_ff dut(q,qbar,d,clk,reset);
 
always #5 clk = ~clk;
initial begin
$monitor("time=%0d,clk=%b,reset=%b,d=%b,q=%b,qbar=%b",$time,clk,reset,d,q,qbar);
clk=0;
d=0;
reset =0; #10;
reset =1; #10;

d=1;#10;
reset=0;#10;

$finish;

end
endmodule