module tb();
reg [7:0]in;
wire [2:0]out;

priority_encoder U0(in,out);

initial begin
$monitor("in=%b,out=%b",in,out);

in=7'b1011100;#5;
in=7'b0000010;#5;
in=7'b1100000;#5;
end

endmodule
