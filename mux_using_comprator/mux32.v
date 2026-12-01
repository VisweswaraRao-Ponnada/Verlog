module mux32(out,in,sel);
input [31:0]in;
output out;
input [4:0]sel;

assign out=in[sel];
endmodule