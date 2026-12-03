module ha(sum,carry,a,b);
input a,b;
output sum,carry;

assign sum=a^b;
assign carry=a&b;
endmodule

module two_ha_oneFA(Sum,Carry,A,B,C);
input A,B,C;
output Sum,Carry;

wire w1,w2,w3;

//ha(sum,carry,a,b);
ha g1(w1,w2,A,B);

//ha(sum,carry,a,b);
ha g2(Sum,w3,w1,C);


or g3(Carry,w2,w3);
endmodule



