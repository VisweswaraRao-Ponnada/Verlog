
module tb();

reg [31:0] in;
wire out;
reg [4:0] sel;

mux32 dut(out, in, sel);

initial begin
$monitor("Time=%0t | in=%b | sel=%b | out=%b", $time, in, sel, out);
    // Give each input a unique value
    in = 32'b10000000000000100000000000000001;

    // Test all select combinations
    sel = 5'b00000; #10;
    sel = 5'b00001; #10;
    sel = 5'b00010; #10;
    sel = 5'b00011; #10;
    sel = 5'b00100; #10;
    sel = 5'b00101; #10;
    sel = 5'b00110; #10;
    sel = 5'b00111; #10;
    sel = 5'b01000; #10;
    sel = 5'b01001; #10;
    sel = 5'b01010; #10;
    sel = 5'b01011; #10;
    sel = 5'b01100; #10;
    sel = 5'b01101; #10;
    sel = 5'b01110; #10;
    sel = 5'b01111; #10;
    sel = 5'b10000; #10;
    sel = 5'b10001; #10;
    sel = 5'b10010; #10;
    sel = 5'b10011; #10;
    sel = 5'b10100; #10;
    sel = 5'b10101; #10;
    sel = 5'b10110; #10;
    sel = 5'b10111; #10;
    sel = 5'b11000; #10;
    sel = 5'b11001; #10;
    sel = 5'b11010; #10;
    sel = 5'b11011; #10;
    sel = 5'b11100; #10;
    sel = 5'b11101; #10;
    sel = 5'b11110; #10;
    sel = 5'b11111; #10;

end

endmodule