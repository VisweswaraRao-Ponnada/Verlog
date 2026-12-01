module mux4_1(in,lessthan,equal,greaterthan,sel);
input [3:0]in;
output reg lessthan,equal,greaterthan;
input [1:0]sel;

always@(*) begin
case(sel)
     2'b00:lessthan=0;
	 2'b01:lessthan=1;
	 2'b10:lessthan=0;
	 2'b11:lessthan=0;
default:lessthan=2'bx;
endcase
end 

always@(*) begin
case(sel)	 
	 2'b00:equal=1;
	 2'b01:equal=0;
	 2'b10:equal=0;
	 2'b11:equal=1;
default:equal=2'bx;
endcase
end 

always@(*) begin
case(sel)	 
	 2'b00:greaterthan=0;
	 2'b01:greaterthan=0;
	 2'b10:greaterthan=1;
	 2'b11:greaterthan=0;
	 	 
	 default:greaterthan=2'bx;
endcase
end 	 
endmodule