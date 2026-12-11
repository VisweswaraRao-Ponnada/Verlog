module tb();
reg [2:0]a;
wire [7:0]y;
reg en;
integer i;
three_eight_decoder u(y,a,en);
initial begin
en=1;
for(i=0; i<=7; i=i+1)
begin
$monitor("in= %b out = %b",a,y);
a=i; #5;
end

end
endmodule