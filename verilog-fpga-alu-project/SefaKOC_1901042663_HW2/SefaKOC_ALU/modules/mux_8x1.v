//// 8x1 mux

module mux_8x1(output result, input in0, in1, in2, in3, in4, in5, in6, in7, input [2:0] sel);

wire s2n, mux_res1, mux_res2;
wire tempres1, tempres2;

not(s2n, sel[2]);

	mux_4x1 mux0(mux_res1, in0, in1, in2, in3, sel[1], sel[0]);
	mux_4x1 Mux1(mux_res2, in4, in5, in6, in7, sel[1], sel[0]);

//	mux_4x1 mux3(result, mux1_out, mux2_out, 1'b0, 1'b0, sel[2], 1'b0);
	and and0(tempres1, mux_res1, s2n);
	and and1(tempres2, mux_res2, sel[2]);
	or or0(result, tempres1, tempres2);

endmodule

