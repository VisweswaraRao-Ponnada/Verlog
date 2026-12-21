module tb();
reg [15:0]in;
wire out;
reg [3:0]sel;

mux dut(in,out,sel);

initial begin
$monitor("sel=%b,in=%b,out=%b",sel,in,out);

sel=4'b0000; in=16'b0000000000000001;#5;
sel=4'b0001; in=16'b0000000000001101;#5;
sel=4'b0010; in=16'b0000000000000101;#5;
sel=4'b0011; in=16'b0000000000001001;#5;
sel=4'b1000; in=16'b0000000100000001;#5;

end
endmodule