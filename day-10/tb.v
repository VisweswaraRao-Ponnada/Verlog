module tb();
reg a,b,c;
wire diff,barrow;

integer i;

Full_subtractor dude(diff,barrow,a,b,c);
initial begin

for(i=0; i<=7; i=i+1)begin
$monitor("A=>%b,B=>%b,C=>%b,DIFF=>%b,BARROW=>%b",a,b,c,diff,barrow);
{a,b,c}=i; #5;
end
end
endmodule

