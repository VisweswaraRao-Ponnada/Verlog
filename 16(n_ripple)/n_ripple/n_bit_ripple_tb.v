module tb1();
parameter n=4;
reg [(n-1):0]A,B;
wire[(n-1):0]SUM;

reg Cin;
wire Cout;

n_bit_ripple_adder dut(SUM,A,B,Cin,Cout);

initial begin
$monitor("A=%b,b=%b,SUM=%b,Cout=%b",A,B,SUM,Cout);
A=4'b1010;
B=4'b0101;
Cin=1'b0;
#5;

A=4'b1111;
B=4'b0101;
Cin=1'b0;
#5;

end
endmodule



