// 4 bit carry look ahead adder testbench

module cla_adder_4bit_testbench();

	reg [3:0]a;
	reg [3:0]b;
	reg c_in;
	wire [3:0]result;	
	wire c_out;
	
	parameter TIME_DELAY = 5;
	
	cla_adder_4bit cla0(result, c_out, a, b, c_in);
	
	initial begin
		#0 a=0; b=0; c_in=0;
		#TIME_DELAY $display("4bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);
		
		#TIME_DELAY a=4; b=5; c_in=1;
		#TIME_DELAY $display("4bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);
		
		#TIME_DELAY a=10; b=6; c_in=0;
		#TIME_DELAY $display("4bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);
		
		#TIME_DELAY a=10; b=9; c_in=1;
		#TIME_DELAY $display("4bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);
		
		
	end


endmodule
