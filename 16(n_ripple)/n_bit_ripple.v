module n_bit_ripple_adder(SUM,A,B,Cin,Cout);

parameter n=4;

input [(n-1):0]A,B;
output[(n-1):0]SUM;

input Cin;
output Cout;

wire [n:0]carry; //wires b/w the carryes 

assign carry[0]=Cin;
assign Cout=carry[n];

genvar i;

generate 
  for(i=0; i<n; i=i+1)
   begin
  wire w1,w2,w3;
  
  xor g1(w1,A[i],B[i]);
  xor g2(SUM[i],w1,carry[i]); //we initially carry[0]=Cin
  
  and g3(w2,w1,carry[i]); 
  and g4(w3,A[i],B[i]);
  
  or g5(carry[i+1],w2,w3);
  end
  endgenerate
  
   
   endmodule


