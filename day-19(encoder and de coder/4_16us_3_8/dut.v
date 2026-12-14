module three_8_decoder(out,in,en);
input [2:0]in;
output reg[7:0]out;
input en;

always@(*) begin
if(en) begin
case (in)
        3'b000: out = 8'b00000001;
        3'b001: out = 8'b00000010;
        3'b010: out = 8'b00000100;
        3'b011: out = 8'b00001000;
        3'b100: out = 8'b00010000;
        3'b101: out = 8'b00100000;
        3'b110: out = 8'b01000000;
        3'b111: out = 8'b10000000;
        default:out = 8'b00000000;
endcase
end
else begin
out = 8'b00000000;
end
end

endmodule
module four_16_decoder(out,in,en);
input [3:0]in;
output [15:0]out;
input en;

wire en1,en2;

assign en1 = en & ~in[3];  //en1 = 1 & ~0 = 1
assign en2 = en &  in[3];  //en2 = 1 &  0 = 0


three_8_decoder g1(out[7:0],in[2:0],en1);

three_8_decoder g2(out[15:8],in[2:0],en2);
endmodule
