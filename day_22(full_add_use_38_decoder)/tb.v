module tb();
reg [2:0]in;
wire [7:0]out;
reg en;
wire sum,carry;
integer i;

three_8_decoder u0(out,in,en,sum,carry);

initial begin
en=1;
for(i=0; i<=7; i=i+1) 
begin
$monitor("in=%b,sum=%b,carry=%b",in,sum,carry);
in=i; #5;
end
end
endmodule
