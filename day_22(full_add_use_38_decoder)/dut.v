module three_8_decoder(out,in,en,sum,carry);
input [2:0]in;
output reg[7:0]out;
input en;
output sum,carry;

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
or g1(sum,out[1],out[2],out[4],out[7]);
or g2(carry,out[3],out[5],out[6],out[7]);
endmodule





