module tb();
reg [3:0]a,b;
reg cin;
wire [3:0]sum1,sum2,sum;
wire cout;

four_bit_select_adder u(sum,sum1,sum2,cout,a,b,cin);

initial begin
$monitor("a = %b,b = %b,cin = %b, sum => %b, cout => %b",a,b,cin,sum,cout);

a=4'b1001; 
b=4'b0110;
cin=0;
#5;

cin=1;
#5;
end

endmodule