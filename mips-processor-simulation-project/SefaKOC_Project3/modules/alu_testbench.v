


module alu_testbench();

 reg [31:0] alu_src1, alu_src2;
  reg [2:0] alu_ctr;
  wire [31:0] alu_result;
  wire zero_bit;

  // Instantiate ALU module
  alu alutb (
    .alu_result(alu_result),
    .zero_bit(zero_bit),
    .alu_src1(alu_src1),
    .alu_src2(alu_src2),
    .alu_ctr(alu_ctr)
  );
  
  
//000 and
//001 or
//010 xor
//011 nor
//100 slt
//101 add
//110 sub
//111 empty

  initial begin
    // Initialize a and b with binary values
    alu_src1 = 32'b011010; // 26
    alu_src2 = 32'b00001011; // 11

    // Perform ALU operations and display results with binary values
    #10 alu_ctr = 3'b000;
    #10 $display("ALU AND -> alu_src1=%b, alu_src2=%b, alu_ctr=%b, alu_result=%b, zero_bit=%b", alu_src1, alu_src2, alu_ctr, alu_result, zero_bit);

    #10 alu_ctr = 3'b001;
    #10 $display("ALU OR -> alu_src1=%b, alu_src2=%b, alu_ctr=%b, alu_result=%b, zero_bit=%b", alu_src1, alu_src2, alu_ctr, alu_result, zero_bit);

    #10 alu_ctr = 3'b010;
    #10 $display("ALU XOR -> alu_src1=%b, alu_src2=%b, alu_ctr=%b, alu_result=%b, zero_bit=%b", alu_src1, alu_src2, alu_ctr, alu_result, zero_bit);

    #10 alu_ctr = 3'b011;
    #10 $display("ALU NOR -> alu_src1=%b, alu_src2=%b, alu_ctr=%b, alu_result=%b, zero_bit=%b", alu_src1, alu_src2, alu_ctr, alu_result, zero_bit);

    #10 alu_ctr = 3'b100;
    #10 $display("ALU SET LESS THAN -> alu_src1=%b, alu_src2=%b, alu_ctr=%b, alu_result=%b, zero_bit=%b", alu_src1, alu_src2, alu_ctr, alu_result, zero_bit);

    #10 alu_ctr = 3'b101;
    #10 $display("ALU ADD -> alu_src1=%b, alu_src2=%b, alu_ctr=%b, alu_result=%b, zero_bit=%b", alu_src1, alu_src2, alu_ctr, alu_result, zero_bit);

    #10 alu_ctr = 3'b110;
    #10 $display("ALU SUB -> alu_src1=%b, alu_src2=%b, alu_ctr=%b, alu_result=%b, zero_bit=%b", alu_src1, alu_src2, alu_ctr, alu_result, zero_bit);


  end
  
  
  

endmodule
