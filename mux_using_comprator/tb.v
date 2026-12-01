module tb();
reg [3:0]in;
wire lessthan,equal,greaterthan;
reg [1:0]sel;

mux4_1  dut(in,lessthan,equal,greaterthan,sel);

initial begin
$monitor("sel=%b,in=%b,lessthan=%b,equal=%b,greaterthan=%b",sel,in,lessthan,equal,greaterthan);


in=4'b1111; sel=2'b00; #5;
in=4'b1111; sel=2'b01; #5;
in=4'b1111; sel=2'b10; #5;
in=4'b1111; sel=2'b11; #5;
end
endmodule