module tb();

reg s,r,clk,reset;
wire q,qbar;

sr_ff dut(q,qbar,s,r,clk,reset);

initial begin

    $monitor("time=%0t clk=%b reset=%b s=%b r=%b q=%b qbar=%b",
             $time,clk,reset,s,r,q,qbar);

    clk=0;
    reset=0;
    s=0;
    r=0;

    #5 reset=1;     // Asynchronous reset
    #5 reset=0;

    #5 clk=1;
    s=1; r=0;       // Set
    #5 clk=0;

    #5 reset=1;     // Reset while CLK=0
    #5 reset=0;


   
end

endmodule