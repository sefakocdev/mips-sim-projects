// 32 bit carry look ahead adder


module cla_adder_32bit(output [31:0]result, output c_out, input [31:0]a, input [31:0]b, input c_in);
	
	wire c4, c8, c12, c16, c20, c24, c28;
	wire [7:0]P;
	wire [7:0]G;
	
	wire w0;
	wire [1:0]w1;
	wire [2:0]w2;
	wire [3:0]w3;
	wire [4:0]w4;
	wire [5:0]w5;
	wire [6:0]w6;
	wire [7:0]w7;

	
	cla_adder_4bit cla4_0(result[3:0], G[0], P[0], a[3:0], b[3:0], c_in);
	and (w0, P[0], c_in);
	or (c4, G[0], w0);
  
	cla_adder_4bit cla4_1(result[7:4], G[1], P[1], a[7:4], b[7:4], c4);
	and (w1[0], P[1], w0);
	and (w1[1], P[1], G[0]);
	or (c8, G[1], w1[1], w1[0]);
	
	cla_adder_4bit cla4_2(result[11:8], G[2], P[2], a[11:8], b[11:8], c8);
	and (w2[0], P[2], w1[0]);
	and (w2[1], P[2], w1[1]);
	and (w2[2], P[2], G[1]);
	or (c12, G[2], w2[2], w2[1], w2[0]);
	
	cla_adder_4bit cla4_3(result[15:12], G[3], P[3], a[15:12], b[15:12], c12);
	and (w3[0], P[3], w2[0]);
	and (w3[1], P[3], w2[1]);
	and (w3[2], P[3], w2[2]);
	and (w3[3], P[3], G[2]);
	or (c16, G[3], w3[3], w3[2], w3[1], w3[0]);

	cla_adder_4bit cla4_4(result[19:16], G[4], P[4], a[19:16], b[19:16], c16);
	and (w4[0], P[4], w3[0]);
	and (w4[1], P[4], w3[1]);
	and (w4[2], P[4], w3[2]);
	and (w4[3], P[4], w3[3]);
	and (w4[4], P[4], G[3]);
	or (c20, G[4], w4[4], w4[3], w4[2], w4[1], w4[0]);

	cla_adder_4bit cla4_5(result[23:20], G[5], P[5], a[23:20], b[23:20], c20);
	and (w5[0], P[5], w4[0]);
	and (w5[1], P[5], w4[1]);
	and (w5[2], P[5], w4[2]);
	and (w5[3], P[5], w4[3]);
	and (w5[4], P[5], w4[4]);
	and (w5[5], P[5], G[4]);
	or (c24, G[5], w5[5], w5[4], w5[3], w5[2], w5[1], w5[0]);

	cla_adder_4bit cla4_6(result[27:24], G[6], P[6], a[27:24], b[27:24], c24);
	and (w6[0], P[6], w5[0]);
	and (w6[1], P[6], w5[1]);
	and (w6[2], P[6], w5[2]);
	and (w6[3], P[6], w5[3]);
	and (w6[4], P[6], w5[4]);
	and (w6[5], P[6], w5[5]);
	and (w6[6], P[6], G[5]);
	or (c28, G[6], w6[6], w6[5], w6[4], w6[3], w6[2], w6[1], w6[0]);

	cla_adder_4bit cla4_7(result[31:28], G[7], P[7], a[31:28], b[31:28], c28);
	and (w7[0], P[7], w6[0]);
	and (w7[1], P[7], w6[1]);
	and (w7[2], P[7], w6[2]);
	and (w7[3], P[7], w6[3]);
	and (w7[4], P[7], w6[4]);
	and (w7[5], P[7], w6[5]);
	and (w7[6], P[7], w6[6]);
	and (w7[7], P[7], G[6]);
	or (c_out, G[7], w7[7], w7[6], w7[5], w7[4], w7[3], w7[2], w7[1], w7[0]);

endmodule