module d_ff(q,qbar,d,clk,reset);
input d,clk,reset;
output reg q;
output qbar;

assign qbar=~q;

always@(posedge clk or negedge reset) begin
if(!reset)
   q <= 1'b0;
else
    q <= d;    

end

endmodule
