module tb();
reg t,reset,clk;
wire q,qbar;

t_ff dut(q,qbar,reset,clk,t);

always #5 clk = ~clk;

initial begin
$monitor("time=%0t,clk=%b,t=%b,reset=%b,q=%b,qbar=%b",$time,clk,t,reset,q,qbar);

clk=0;
t=0;
 reset=0;#5;
 reset=1;#10;
 t=0;#10;
 t=1;#10;
 
 reset=0;#5;
 $finish;
 end
 endmodule 
