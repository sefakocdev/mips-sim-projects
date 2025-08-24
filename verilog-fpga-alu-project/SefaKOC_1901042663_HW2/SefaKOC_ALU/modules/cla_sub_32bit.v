// 32 bit substractor with using carry look ahead adder


module cla_sub_32bit(output [31:0]result, output c_out, input [31:0]a, input [31:0]b, input c_in);
	
	wire [31:0]ones_complement;
	wire [31:0]twos_complement;
	wire c1;
	wire tempc;
	
	
	// take two's complement of b
	xor_32bit xor0(ones_complement, b, 32'hFFFFFFFF);
	cla_adder_32bit cla_ad0(twos_complement, tempc, ones_complement, 32'b1, 1'b0);

	// add a with -b
	cla_adder_32bit cla0(result, c_out, a, twos_complement, c_in);
  
endmodule