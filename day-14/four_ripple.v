module fa(sum,carry,a,b,c);
input a,b,c;
output sum,carry;

assign sum=a^b^c;
assign carry=((a&b)|(b&c)|(a&c));
endmodule

module f4_bit_ripple_add(Sum,A,B,Cin,cout);
input [3:0]A,B;
input Cin;
output [3:0]Sum;
output cout;

wire [2:0]Carrry;


fa g1(.sum(Sum[0]),.carry(Carrry[0]),.a(A[0]),.b(B[0]),.c(Cin));

fa g2(.sum(Sum[1]),.carry(Carrry[1]),.a(A[1]),.b(B[1]),.c(Carrry[0]));

fa g3(.sum(Sum[2]),.carry(Carrry[2]),.a(A[2]),.b(B[2]),.c(Carrry[1]));

fa g4(.sum(Sum[3]),.carry(cout),.a(A[3]),.b(B[3]),.c(Carrry[2]));

endmodule



