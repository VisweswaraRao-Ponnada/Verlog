module sr_to_d(q,qbar,clk,reset,d);

input d,clk,reset;
output  q;
output qbar;

wire s,r;

assign s = d;
assign r = ~d;

//sr(q,qbar,s,r,reset,clk);
sr ff1(q,qbar,s,r,reset,clk);

endmodule
