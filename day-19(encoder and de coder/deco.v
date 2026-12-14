module dencoder(temp1,temp2,active_high,active_low,a,b,en,);
input a,b,en;
output [3:0]temp1,temp2;
output [3:0]active_high,active_low;

assign temp1[0]= ~a & ~b;
assign temp1[1]= ~a &  b;
assign temp1[2]=  a & ~b;
assign temp1[3]=  a &  b;

assign temp2[0]= ~(~a & ~b);
assign temp2[1]= ~(~a &  b);
assign temp2[2]= ~( a & ~b);
assign temp2[3]= ~( a &  b);

assign active_high = en ? temp1 : 4'bx;
assign active_low = en ? temp2 :  4'bx;

endmodule 
