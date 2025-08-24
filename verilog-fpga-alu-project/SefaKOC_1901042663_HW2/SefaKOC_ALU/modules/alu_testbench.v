module alu_testbench();
  reg  in0, in1, in2, in3, s1, s0;
  reg  [31:0] a;
  reg  [31:0] b;
  reg  [31:0] c;
  reg  [31:0] d;
  reg  [2:0] ALUop;
  wire [31:0] result;
  reg  CLK;
  reg  reset;

  alu alu_inst(.result(result), .a(a), .b(b), .ALUop(ALUop), .CLK(CLK), .reset(reset));


  initial begin
    CLK = 1'b0;
    reset = 1'b1;

    #5
    reset = 1'b0;

  end


  always begin
    #1
      CLK = ~CLK;
  end

  initial begin
    // Initialize a and b with binary values
    a = 32'b011010; // 26
    b = 32'b00001011; // 11

    // Perform ALU operations and display results with binary values
    #5 ALUop = 3'b000;
    #5 $display("ALU AND -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);

    #5 ALUop = 3'b001;
    #5 $display("ALU OR -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);

    #5 ALUop = 3'b010;
    #5 $display("ALU XOR -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);

    #5 ALUop = 3'b011;
    #5 $display("ALU NOR -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);

    #5 ALUop = 3'b100;
    #5 $display("ALU LESS THAN -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);

    #5 ALUop = 3'b101;
    #5 $display("ALU CLA ADD -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);

    #5 ALUop = 3'b110;
    #5 $display("ALU CLA SUB -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);

    #5 ALUop = 3'b111;
    #500 $display("ALU CLA MOD -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);


    // Additional test cases to show that:
	 // sett less than, add , sub operations works with negative values
    #5 a = 32'b11111111111111111111111110110000; // -80
    b = 32'b00001011; // 11
    ALUop = 3'b100;
    #5 $display("ALU LESS THAN -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);

    #5 a = 32'b011010; // 26
    b = 32'b11111111111111111111111110110000; // -80
    ALUop = 3'b110;
    #5 $display("ALU CLA SUB -> time: %0t, a=%b, b=%b, ALUop=%b, result=%b", $time, a, b, ALUop, result);
  end

endmodule
