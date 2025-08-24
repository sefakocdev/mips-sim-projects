// 32 bit less than testbench

module less_than_32bit_testbench();

  reg [31:0] a;
  reg [31:0] b;
  wire [31:0] result;

  parameter TIME_DELAY = 5;

  less_than_32bit lt0(result, a, b);

	initial begin
		#0 a = 0; b = 0;
		#TIME_DELAY $display("32bit less than -> time: %0t,  %d - %d	=> result=%d", $time, a, b, result);

		#TIME_DELAY a = 6543; b = 19;
		#TIME_DELAY $display("32bit less than -> time: %0t,  %d - %d	=> result=%d", $time, a, b, result);
		
	
		#TIME_DELAY a = 2023; b = 4560;
		#TIME_DELAY $display("32bit less than -> time: %0t,  %d - %d	=> result=%d", $time, a, b, result);
		
		#TIME_DELAY a = 12345; b = 12345;
		#TIME_DELAY $display("32bit less than -> time: %0t,  %d - %d	=> result=%d", $time, a, b, result);
		end

endmodule
