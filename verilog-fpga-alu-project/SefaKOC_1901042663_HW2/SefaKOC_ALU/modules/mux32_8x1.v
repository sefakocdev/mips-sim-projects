
module mux32_8x1 (output [31:0]r, input [31:0]a, input [31:0]b, input [31:0]c, input [31:0]d, input [31:0]e, input [31:0]f, input [31:0]g, input [31:0]h, input [2:0]s);
  
  wire [31:0] w1, w2, w3, w4, w12, w34;

  mux32_2x1 mux1 (w1, a, b, s[0]);
  mux32_2x1 mux2 (w2, c, d, s[0]);
  mux32_2x1 mux3 (w3, e, f, s[0]);
  mux32_2x1 mux4 (w4, g, h, s[0]);

  mux32_2x1 mux5 (w12, w1, w2, s[1]);
  mux32_2x1 mux6 (w34, w3, w4, s[1]);

  mux32_2x1 mux7 (r, w12, w34, s[2]);
  
endmodule
