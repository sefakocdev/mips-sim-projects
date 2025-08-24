`define DELAY 20
module mux_4x1_testbench(); 
reg  a, b, c, d, s0, s1, enable;
wire res;

// FXMT stands for FourMuxTestbench
mux_4x1 FMXT(res, a, b, c, d, s1, s0);

initial begin
a = 11; b = 22; c = 33; d = 44; s1 = 0; s0 = 0;
//#`DELAY;
//a = 1'b1; b = 1'b0; c = 1'b0; d = 1'b0; s1 = 1'b0; s0 = 1'b1;
//#`DELAY;
//a = 1'b0; b = 1'b1; c = 1'b1; d = 1'b0; s1 = 1'b1; s0 = 1'b0;
//#`DELAY;
//a = 1'b1; b = 1'b0; c = 1'b0; d = 1'b1; s1 = 1'b1; s0 = 1'b1;
end
 
 
initial
begin
$monitor("4XMUX Test: time = %d, result=%d a =%d, b =%d,c =%d, d =%d, s0 =%d, s1 =%d", $time,res,a, b, c, d, s0, s1);
end
 
endmodule