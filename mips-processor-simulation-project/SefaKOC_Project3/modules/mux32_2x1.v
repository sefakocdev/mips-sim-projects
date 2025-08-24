

module mux32_2x1(output [31:0] result, input [31:0] a, input [31:0] b, input s);

	mux_2x1 mux_2x1_0 (result[0], a[0], b[0], s);
	mux_2x1 mux_2x1_1 (result[1], a[1], b[1], s);
	mux_2x1 mux_2x1_2 (result[2], a[2], b[2], s);
	mux_2x1 mux_2x1_3 (result[3], a[3], b[3], s);
	mux_2x1 mux_2x1_4 (result[4], a[4], b[4], s);
	mux_2x1 mux_2x1_5 (result[5], a[5], b[5], s);
	mux_2x1 mux_2x1_6 (result[6], a[6], b[6], s);
	mux_2x1 mux_2x1_7 (result[7], a[7], b[7], s);
	mux_2x1 mux_2x1_8 (result[8], a[8], b[8], s);
	mux_2x1 mux_2x1_9 (result[9], a[9], b[9], s);
	mux_2x1 mux_2x1_10(result[10], a[10], b[10], s);
	mux_2x1 mux_2x1_11(result[11], a[11], b[11], s);
	mux_2x1 mux_2x1_12(result[12], a[12], b[12], s);
	mux_2x1 mux_2x1_13(result[13], a[13], b[13], s);
	mux_2x1 mux_2x1_14(result[14], a[14], b[14], s);
	mux_2x1 mux_2x1_15(result[15], a[15], b[15], s);
	mux_2x1 mux_2x1_16(result[16], a[16], b[16], s);
	mux_2x1 mux_2x1_17(result[17], a[17], b[17], s);
	mux_2x1 mux_2x1_18(result[18], a[18], b[18], s);
	mux_2x1 mux_2x1_19(result[19], a[19], b[19], s);
	mux_2x1 mux_2x1_20(result[20], a[20], b[20], s);
	mux_2x1 mux_2x1_21(result[21], a[21], b[21], s);
	mux_2x1 mux_2x1_22(result[22], a[22], b[22], s);
	mux_2x1 mux_2x1_23(result[23], a[23], b[23], s);
	mux_2x1 mux_2x1_24(result[24], a[24], b[24], s);
	mux_2x1 mux_2x1_25(result[25], a[25], b[25], s);
	mux_2x1 mux_2x1_26(result[26], a[26], b[26], s);
	mux_2x1 mux_2x1_27(result[27], a[27], b[27], s);
	mux_2x1 mux_2x1_28(result[28], a[28], b[28], s);
	mux_2x1 mux_2x1_29(result[29], a[29], b[29], s);
	mux_2x1 mux_2x1_30(result[30], a[30], b[30], s);
	mux_2x1 mux_2x1_31(result[31], a[31], b[31], s);

endmodule
