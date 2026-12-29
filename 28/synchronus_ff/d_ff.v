module d_ff(q,qbar,d,clk,reset);

input d,clk,reset;
output reg q;
output qbar;

assign qbar= ~q;

always@(posedge clk) begin
if(!reset)begin
   q <= 1'b0;
end
else begin
   q <= d;
   end 
   end
  
endmodule
