

module alu (
	output [31:0] alu_result,
	output zero_bit,
	input [31:0] alu_src1,
	input [31:0] alu_src2,
	input [2:0] alu_ctr
);

//000 and
//001 or
//010 xor
//011 nor
//100 slt
//101 add
//110 sub
//111 move


	wire [31:0] and32_res, or32_res, xor32_res, nor32_res, lt32_res, add32_res, sub32_res, move32_res;
	wire c_out;
	
	and_32bit 			and32	(.result(and32_res),	.a(alu_src1), .b(alu_src2));
	or_32bit 			or32	(.result(or32_res),	.a(alu_src1), .b(alu_src2));
	xor_32bit 			xor32	(.result(xor32_res),	.a(alu_src1), .b(alu_src2));
	nor_32bit 			nor32	(.result(nor32_res),	.a(alu_src1), .b(alu_src2));
	less_than_32bit 	lt32	(.result(lt32_res),	.a(alu_src1), .b(alu_src2));
	cla_adder_32bit 	add32	(.result(add32_res),	.c_out(c_out), .a(alu_src1), .b(alu_src2), .c_in(1'b0));
	cla_sub_32bit 		sub32	(.result(sub32_res),	.c_out(c_out), .a(alu_src1), .b(alu_src2), .c_in(1'b0));

	
	or_32bit 			move32	(.result(move32_res),	.a(alu_src1), .b(0));

	mux32_8x1 mux32_8x1_0(alu_result,and32_res,or32_res,xor32_res,nor32_res,lt32_res,add32_res,sub32_res,move32_res,alu_ctr);


// zero_bit is 1, if result is zero
nor nor_zerobit (zero_bit, alu_result[31], alu_result[30], alu_result[29], alu_result[28], alu_result[27], alu_result[26], alu_result[25], alu_result[24], alu_result[23], alu_result[22], alu_result[21], alu_result[20], alu_result[19], alu_result[18], alu_result[17], alu_result[16], alu_result[15], alu_result[14], alu_result[13], alu_result[12], alu_result[11], alu_result[10], alu_result[9], alu_result[8], alu_result[7], alu_result[6], alu_result[5], alu_result[4], alu_result[3], alu_result[2], alu_result[1], alu_result[0]);


endmodule


