// 32 bit carry look ahead adder testbench

module cla_adder_32bit_testbench();

  reg [31:0] a;
  reg [31:0] b;
  reg c_in;
  wire [31:0] result;
  wire c_out;

  parameter TIME_DELAY = 5;

  cla_adder_32bit cla0(result, c_out, a, b, c_in);

  initial begin
    #0 a = 0; b = 0; c_in = 1;
    #TIME_DELAY $display("32bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

    #TIME_DELAY a = 525; b = 102; c_in = 0;
    #TIME_DELAY $display("32bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

    #TIME_DELAY a = 4567; b = 3210; c_in = 0;
    #TIME_DELAY $display("32bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

    #TIME_DELAY a = 87654321; b = 12345678; c_in = 0;
    #TIME_DELAY $display("32bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);
	end

endmodule

