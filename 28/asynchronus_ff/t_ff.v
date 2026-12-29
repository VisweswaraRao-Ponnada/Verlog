module t_ff(q,qbar,reset,clk,t);
input t,reset,clk;
output reg q;
output qbar;

assign qbar = ~q;

always@(posedge clk or negedge reset) begin
 if(!reset)begin
   q <= 1'b0;
   end
 else begin
     case(t)
	 1'b0: q <= q;
	 1'b1: q <= ~q; 
   default: q<=1'b0;
endcase
end   
end
endmodule