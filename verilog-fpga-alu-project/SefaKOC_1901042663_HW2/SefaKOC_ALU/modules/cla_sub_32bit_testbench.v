// 32 bit substractor with using carry look ahead adder testbench

module cla_sub_32bit_testbench();

  reg [31:0] a;
  reg [31:0] b;
  reg c_in;
  wire [31:0] result;
  wire c_out;

  parameter TIME_DELAY = 5;

  cla_sub_32bit cla_sub0(result, c_out, a, b, c_in);

	initial begin
		#0 a = 0; b = 0; c_in = 0;
		#TIME_DELAY $display("32bit CLA substractor -> time: %0t,  %d - %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

		#TIME_DELAY a = 197; b = 85; c_in = 0;
		#TIME_DELAY $display("32bit CLA substractor -> time: %0t,  %d - %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);
		
		
		#TIME_DELAY a = 30; b = 20; c_in = 1;
		#TIME_DELAY $display("32bit CLA substractor -> time: %0t,  %d - %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

		#TIME_DELAY a = 350; b = -20; c_in = 0;
		#TIME_DELAY $display("32bit CLA substractor -> time: %0t,  %d - -20 (c_in=%d) => result=%d, c_out=%d", $time, a, c_in, result, c_out);
  end

endmodule