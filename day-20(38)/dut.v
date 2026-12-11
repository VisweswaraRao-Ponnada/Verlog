module one_two_decoder(out, in, en);

input in;
input en;
output reg [1:0] out;

always @(*) begin

    if(en) begin
        case(in)
            1'b0: out = 2'b01;
            1'b1: out = 2'b10;
            default: out = 2'b00;
        endcase
    end

    else begin
        out = 2'b00;
    end

end

endmodule


module three_eight_decoder(y, a, en);

input [2:0] a;
input en;
output [7:0] y;

wire [5:0] w;

one_two_decoder g1(w[1:0], a[2], en);

one_two_decoder g2(w[3:2], a[1], w[0]);
one_two_decoder g3(w[5:4], a[1], w[1]);

one_two_decoder g4(y[1:0], a[0], w[2]);
one_two_decoder g5(y[3:2], a[0], w[3]);
one_two_decoder g6(y[5:4], a[0], w[4]);
one_two_decoder g7(y[7:6], a[0], w[5]);

endmodule
```
