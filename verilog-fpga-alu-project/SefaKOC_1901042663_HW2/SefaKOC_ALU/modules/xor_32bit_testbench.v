// 32 bit xor testbench

module xor_32bit_testbench();

  reg [31:0] a;
  reg [31:0] b;
  wire [31:0] result;

  parameter TIME_DELAY = 5;
  
  xor_32bit xor32_0(.result(result), .a(a), .b(b));

	initial begin
		#0 a = 32'hFFFFFFFF; b=32'hFFFFFFFF;
		#TIME_DELAY $display("32 bit xor -> time:   %0t, %8h & %8h => result=%8h", $time, a, b, result);

		#TIME_DELAY a=32'h00000000; b=32'hFFFFFFFF;
		#TIME_DELAY $display("32 bit xor -> time:  %0t, %8h & %8h => result=%8h", $time, a, b, result);

		#TIME_DELAY a=32'h00000000; b=32'h00000000;
		#TIME_DELAY $display("32 bit xor -> time:  %0t, %8h & %8h => result=%8h", $time, a, b, result);
	end

endmodule
