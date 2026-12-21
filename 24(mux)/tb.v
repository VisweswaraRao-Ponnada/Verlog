module tb();
reg [3:0]in;
wire out;
reg [1:0]sel;

mux4_1 dut(in,out,sel);

initial begin
$monitor("sel=%b,in=%b,out=%b",sel,in,out);


in=4'b0001; sel=2'b00; #5;
in=4'b0010; sel=2'b01; #5;
in=4'b1011; sel=2'b10; #5;
in=4'b1000; sel=2'b11; #5;
end
endmodule
