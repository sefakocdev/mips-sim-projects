// 32 bit ALU

module alu(output [31:0]result, input [31:0]a, input [31:0]b, input [2:0] ALUop, input CLK, input reset);
	
	wire [31:0] and32_res, or32_res, xor32_res, nor32_res, lt32_res, add32_res, sub32_res, mod32_res;
	wire c_out;
	
	and_32bit 			and32	(.result(and32_res),	.a(a), .b(b));
	or_32bit 			or32	(.result(or32_res),	.a(a), .b(b));
	xor_32bit 			xor32	(.result(xor32_res),	.a(a), .b(b));
	nor_32bit 			nor32	(.result(nor32_res),	.a(a), .b(b));
	less_than_32bit 	lt32	(.result(lt32_res),	.a(a), .b(b));
	cla_adder_32bit 	add32	(.result(add32_res),	.c_out(c_out), .a(a), .b(b), .c_in(1'b0));
	cla_sub_32bit 		sub32	(.result(sub32_res),	.c_out(c_out), .a(a), .b(b), .c_in(1'b0));
	mod_fsm				mod32	(.result(mod32_res), .a(a), .b(b), .CLK(CLK), .reset(reset));
	

	mux32_8x1 mux32_8x1_0(result,and32_res,or32_res,xor32_res,nor32_res,lt32_res,add32_res,sub32_res,mod32_res,ALUop);

endmodule
