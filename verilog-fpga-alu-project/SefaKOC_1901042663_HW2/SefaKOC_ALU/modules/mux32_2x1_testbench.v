`define DELAY 20

module mux32_2x1_testbench();
reg [31:0] a, b;
reg s;
wire [31:0] res;

mux32_2x1  mux32_2x1_0(res,a, b, s);

initial begin
a = 'd100; b = 'd200; s = 1'd0;
#`DELAY;
a = 'd100; b = 'd200; s = 1'd1;
#`DELAY;
a = 'd50; b = 'd30; s = 1'd0;
#`DELAY;
a = 'd50; b = 'd30; s = 1'd0;
end
 
 
initial
begin
$monitor("time = %2d, a =%d, b=%d, s=%b, res=%d", $time, a, b, s, res);
end
 
endmodule