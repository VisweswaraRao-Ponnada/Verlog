module tb();
reg a,b,en;
wire [3:0]temp1,temp2;
wire [3:0]active_high,active_low;

dencoder dut(temp1,temp2,active_high,active_low,a,b,en,);

initial 
begin
$display("                    active high  activ low");
$monitor("en=%b,a = %b b = %b   y => %b     y => %b ",en,a,b,active_high,active_low);

en=0; a=0; b=0;#5;
en=1; a=0; b=0;#5;
en=1; a=0; b=1;#5;
en=1; a=1; b=0;#5;
en=1; a=1; b=1;#5;

end
endmodule

