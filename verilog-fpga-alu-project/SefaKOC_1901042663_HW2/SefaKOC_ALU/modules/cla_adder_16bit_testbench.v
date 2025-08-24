// 16 bit carry look ahead adder testbench

module cla_adder_16bit_testbench();

  reg [15:0] a;
  reg [15:0] b;
  reg c_in;
  wire [15:0] result;
  wire c_out;

  parameter TIME_DELAY = 5;

  cla_adder_16bit cla0(result, c_out, a, b, c_in);

  initial begin
    #0 a = 0; b = 0; c_in = 0;
    #TIME_DELAY $display("16bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

    #TIME_DELAY a = 65535; b = 1; c_in = 0;
    #TIME_DELAY $display("16bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

    #TIME_DELAY a = 32767; b = 32768; c_in = 1;
    #TIME_DELAY $display("16bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

    #TIME_DELAY a = 12345; b = 54321; c_in = 1;
    #TIME_DELAY $display("16bit CLA adder -> time: %0t,  %d + %d (c_in=%d) => result=%d, c_out=%d", $time, a, b, c_in, result, c_out);

  end

endmodule
