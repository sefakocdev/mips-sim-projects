// 32 bit set less than

module less_than_32bit(output [31:0]result, input [31:0]a, input [31:0]b);

	wire [31:0] res;
	wire c_out;
	
	// Subtract b from a
	cla_sub_32bit subtractor(res, c_out, a, b, 1'b0);
	
	// make slt 1 if most significiant bit of res is 1
	and_32bit and32_0(result, {32{res[31]}},32'd1);

endmodule
