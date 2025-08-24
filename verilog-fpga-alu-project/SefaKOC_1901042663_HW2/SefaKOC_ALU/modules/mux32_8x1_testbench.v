`define DELAY 20

module mux32_8x1_testbench();
  reg [31:0] a, b, c, d, e, f, g, h;
  reg [2:0] s;
  wire [31:0] res;

  mux32_8x1  mux32_8x1_0(res, a, b, c, d, e, f, g, h, s);

  initial begin
    a = 100; b = 200; c = 300; d = 400;
    e = 500; f = 600; g = 700; h = 800;
    s = 3'b000;

    #`DELAY;

    a = 100; b = 200; c = 300; d = 400;
    e = 500; f = 600; g = 700; h = 800;
    s = 3'b001;

    #`DELAY;

    a = 50; b = 30; c = 70; d = 90;
    e = 100; f = 200; g = 300; h = 400;
    s = 3'b010;

    #`DELAY;

    a = 50; b = 30; c = 70; d = 90;
    e = 100; f = 200; g = 300; h = 400;
    s = 3'b011;
	end
 
  initial begin
    $monitor("time = %2d, a = %d, b = %d, c = %d, d = %d, e = %d, f = %d, g = %d, h = %d, s = %d, res = %d", $time, a, b, c, d, e, f, g, h, s, res);
  end
 
endmodule
