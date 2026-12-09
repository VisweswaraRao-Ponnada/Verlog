module mux(out,s,A,B);
input A,B,s;
output out;
assign out=s ? B : A;

endmodule

module four_bit_select_adder(sum,sum1,sum2,cout,a,b,cin);
input [3:0]a,b;
input cin;
output [3:0]sum1,sum2,sum;
output cout;

wire cout1,cout2;
wire cin1,cin2;

assign cin1=1'b0;
assign cin2=1'b1;

n_bit_ripple_adder g1(sum1,a,b,cin1,cout1);

n_bit_ripple_adder g2(sum2,a,b,cin2,cout2);

mux g3(cout,cin,cout1,cout2);
mux g4(sum[0],cin,sum1[0],sum2[0]);
mux g5(sum[1],cin,sum1[1],sum2[1]);
mux g6(sum[2],cin,sum1[2],sum2[2]);
mux g7(sum[3],cin,sum1[3],sum2[3]);

endmodule