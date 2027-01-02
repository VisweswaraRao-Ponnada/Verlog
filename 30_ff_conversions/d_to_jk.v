module d_to_jk(q,qbar,d,clk,reset);
input d,clk,reset;
output reg q;
output qbar;

wire j,k;
wire a1,a2,o1;

and g(a1,j,qbar);
and g2(a2,~k,q);
or g3(d,a1,a2);

//d_ff(q,qbar,d,clk,reset); 
d_ff ff(q,qbar,d,clk,reset);


endmodule