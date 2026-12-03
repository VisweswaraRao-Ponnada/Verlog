module tb();
reg A,B,C;
wire Diff,Borrow;
integer i;

fs_using_hs dude(Diff,Borrow,A,B,C);
initial begin

for(i=0; i<=7; i=i+1)
begin
$monitor("A=%b,B=%b,C=%b,   DIFFERENCE => %b,  BORROW =>%b",A,B,C,Diff,Borrow);
{A,B,C}=i; #5;
end
end
endmodule



 