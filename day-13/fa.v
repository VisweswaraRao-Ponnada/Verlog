
module fa(cout,sum,a,b,cin);

input a,b,cin;
output sum,cout;

wire t1,t2,t3;

//sum
xor G1(sum,a,b,cin);

//cout
and G2(t1,a,b);
and G3(t2,b,cin);
and G4(t3,a,cin);

or G5(cout,t1,t2,t3);

endmodule