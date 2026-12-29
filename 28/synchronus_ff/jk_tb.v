module tb();
reg j,k,clk,reset;
wire q,qbar;

jk_ff dut(q,qbar,j,k,clk,reset);

always #5 clk =~clk;

initial begin
$monitor("time=%0t,clk=%b,j=%b,k=%b,reset=%b,q,=%b,qbar=%b",$time,clk,j,k,reset,q,qbar);

clk=0;
j=0; k=0; reset=0;#10;

reset =1;#10;

j=0; k=1;#10;
j=1; k=0;#10;
j=1; k=1;#10;

reset=0;#5;

  $finish;
end
endmodule