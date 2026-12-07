module tb();
reg [3:0]a,b;
wire [3:0]sum;
reg cin;
wire c,cout;
wire [3:0]carry;

four_BCD dut(.a(a),.b(b),.sum(sum),.cin(cin),.c(c),.cout(cout),.carry(carry));

initial begin
$monitor("a=%b,b=%b,carry=%b,sum=%b",a,b,carry,sum);

a=4'b1010;
b=4'b0101;
cin=1'b0;
#5;

a=4'b0011;
b=4'b0011;
cin=1'b0;
#5;


end
endmodule


