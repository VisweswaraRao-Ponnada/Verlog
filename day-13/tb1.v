module tb();
reg A,B,C;
wire Sum,Carry;
integer i;

two_ha_oneFA sasi(Sum,Carry,A,B,C);
initial begin

for(i=0; i<=7; i=i+1)
begin
$monitor("A=%b,B=%b,C=%b,   SUM => %b,  CARRY =>%b",A,B,C,Sum,Carry);
{A,B,C}=i; #5;
end
end
endmodule



 