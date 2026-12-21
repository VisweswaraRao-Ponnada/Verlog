module mux(in,out,sel);
input [15:0]in;
output out;
input [3:0]sel;

wire [3:0]w;

mux4_1 g1(in[3:0],   w[0], sel[1:0]);
mux4_1 g2(in[7:4],   w[1], sel[1:0]);
mux4_1 g3(in[11:8],  w[2], sel[1:0]);
mux4_1 g4(in[15:12], w[3], sel[1:0]);

mux4_1 g5(w[3:0], out, sel[3:2]);
endmodule