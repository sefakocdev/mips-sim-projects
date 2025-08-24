// 16 bit carry look ahead adder

module cla_adder_16bit(output [15:0]result, output c_out, input [15:0]a, input [15:0]b, input c_in);
	
	wire [3:1]c;

	cla_adder_4bit cla0(result[3:0], c[1], a[3:0], b[3:0], c_in);
	cla_adder_4bit cla1(result[7:4], c[2], a[7:4], b[7:4], c[1]);
	cla_adder_4bit cla2(result[11:8], c[3], a[11:8], b[11:8], c[2]);
	cla_adder_4bit cla3(result[15:12], c_out, a[15:12], b[15:12], c[3]);
  
endmodule
