module sr_ff(q,qbar,s,r,clk,reset);

input s,r,clk,reset;
output reg q;
output qbar;

assign qbar = ~q;

always@(posedge clk or negedge reset) begin

  if(!reset)begin
   q <= 1'b0;
   end
  else begin
     case({s,r})
	   2'b00: q <= q;
	   2'b01: q <= 1'b0;
	   2'b10: q <= 1'b1;
       2'b11: q <= 1'bx;
     default :q <= 1'b00;
endcase
end
end
endmodule
	 
	   
  
