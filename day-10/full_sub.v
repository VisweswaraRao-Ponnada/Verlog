module Full_subtractor(diff,barrow,a,b,c);
input a,b,c;
output diff,barrow;
wire n1,n2,n3,n4,n5;

xor g1(n1,a,b);
xor g2(diff,n1,c);

and g3(n2,~a,c);
and g4(n3,~a,b);
and g5(n4,b,c);

or  g6(n5,n2,n3);
or  g7(barrow,n4,n5);

endmodule

