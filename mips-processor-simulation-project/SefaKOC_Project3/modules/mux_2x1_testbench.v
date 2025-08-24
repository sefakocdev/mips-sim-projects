
`define DELAY 20

module mux_2x1_testbench();
  reg a, b, s;
  wire res;

  mux_2x1 mux_2x1_0 (.R(res), .A(a), .B(b), .S(s));

  initial begin
    a = 1'b1; b = 1'b0; s = 1'b0;
    #`DELAY;
    a = 1'b0; b = 1'b1; s = 1'b1;
    #`DELAY;
    a = 1'b0; b = 1'b0; s = 1'b0;
    #`DELAY;
    a = 1'b0; b = 1'b0; s = 1'b1;
    #`DELAY;
    a = 1'b1; b = 1'b1; s = 1'b1;
    #`DELAY;
    a = 1'b1; b = 1'b1; s = 1'b0;
  end

  initial begin
    $monitor("time = %0t, a = %b, b = %b, s = %b, res = %b", $time, a, b, s, res);
  end
endmodule
