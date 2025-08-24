module mod(
output [31:0]result,
input [31:0] a,
input [31:0] b
);

reg CLK;
reg reset;

mod_fsm mod_fsm0(
	.a(a),
	.b(b),
	.reset(reset),
	.CLK(CLK),
	.result(result)
);

initial	
	begin
	CLK = 1'b0;
	reset = 1'b1;
	
	#5
	reset = 1'b0;
	
	end
	
	
always 
	begin
	#1
		CLK = ~CLK;
	end
	
endmodule

