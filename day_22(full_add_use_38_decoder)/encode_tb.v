module tb();
reg [7:0]in;
wire [2:0]out;
reg en;

eight_three_encoder dut(in,out,en);

initial begin
en=1;
$monitor("in=%b,out=%b",in,out);
in=8'b00000001; #5;
in=8'b00000010; #5;
in=8'b00000100; #5;
in=8'b00001000; #5;
in=8'b00010000; #5;
in=8'b00100000; #5;
in=8'b01000000; #5;
in=8'b10000000; #5;


end
endmodule