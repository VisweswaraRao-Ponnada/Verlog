module tb();

reg s,r,clk,reset;
wire q,qbar;

sr_ff dut(q,qbar,s,r,clk,reset);
always #5 clk=~clk;
initial begin

    $monitor("time=%0t clk=%b reset=%b s=%b r=%b q=%b qbar=%b",
             $time,clk,reset,s,r,q,qbar);

    clk=0;
	s=0; r=0; reset=0; #5;

    s=0; r=0; reset=1; #10;

    s=0; r=1; #10;

    s=1; r=0; #10;

    s=1; r=1; #10;

    reset=0; #5;

    $finish;

end

endmodule