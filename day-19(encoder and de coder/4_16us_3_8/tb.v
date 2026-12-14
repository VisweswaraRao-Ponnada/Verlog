module tb();
reg [3:0]in;
wire [15:0]out;
reg en;
integer i;

four_16_decoder  u(out,in,en);
initial begin
en=1;

for(i=0; i<=15; i=i+1)
begin
$monitor("in= %b out = %b",in,out);
in=i; #5;
end

end
endmodule