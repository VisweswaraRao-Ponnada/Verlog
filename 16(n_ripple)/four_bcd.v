module four_BCD(a,b,sum,cin,c,cout,carry);
input [3:0]a,b;
output [3:0]sum;
wire [3:0]s,bb;
input cin;
output c,cout;
output [3:0]carry;

f4_bit_ripple_add u1(.Sum(s),.A(a),.B(b),.Cin(cin),.cout(c));

assign carry=((s[3]&s[2]) | (s[3]&s[1]) | c);
assign bb[0]=1'b0;
assign bb[1]=carry;
assign bb[2]=carry;
assign bb[3]=1'b0;

f4_bit_ripple_add u2(.Sum(sum),.A(s),.B(bb),.Cin(cin),.cout(cout));

endmodule