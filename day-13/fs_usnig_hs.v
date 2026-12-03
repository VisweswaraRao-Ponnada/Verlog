module hs(diff,borrow,a,b);
input a,b;
output diff,borrow;

assign diff=a^b;
assign borrow=(~a)&b;
endmodule

module fs_using_hs(Diff,Borrow,A,B,C);
input A,B,C;
output Diff,Borrow;

wire w1,w2,w3;

//hs(Difference,Borrow,a,b);
hs g1(w1,w2,A,B);

//ha(Difference,Borrow,a,b);
hs g2(Diff,w3,w1,C);

or g3(Borrow,w2,w3);

endmodule



