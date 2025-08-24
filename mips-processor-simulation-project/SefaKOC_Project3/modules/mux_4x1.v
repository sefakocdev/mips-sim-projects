// 4x1 mux

module mux_4x1(output result ,input [31:0]in0, input [31:0]in1, input [31:0]in2, input [31:0]in3, s1, s0);

  wire s0n,s1n; //s0 not, s1 not
  wire w1,w2,w3,w4;

  not n0(s0n,s0);
  not n1(s1n,s1);

  and and1(w1,in0,s1n,s0n);
  and and2(w2,in1,s1n,s0);
  and and3(w3,in2,s1,s0n);
  and and4(w4,in3,s1,s0);

  or or1(result, w1, w2, w3, w4);
endmodule