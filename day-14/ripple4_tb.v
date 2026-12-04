module tb();

reg  [3:0] A, B;
reg        Cin;

wire [3:0] Sum;
wire       cout;

f4_bit_ripple_add dut(.Sum(Sum),.cout(cout),
    .A(A),
    .B(B),
    .Cin(Cin)
);

initial begin

    $monitor("A=%b B=%b Cin=%b Sum=%b Cout=%b",
              A, B, Cin, Sum, cout);

    A = 4'b1010;
    B = 4'b0101;
    Cin = 1'b0;
    #5;

    A = 4'b1111;
    B = 4'b0001;
    Cin = 1'b0;
    #5;

    A = 4'b1010;
    B = 4'b0011;
    Cin = 1'b0;
    #5;
    $finish;#2;
end
endmodule