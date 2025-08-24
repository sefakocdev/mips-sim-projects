

module alu_control_testbench();



  reg [5:0] function_code;
  reg [2:0] ALUop;
  wire [2:0] alu_ctr;
  
  
  alu_control actb(
    .alu_ctr(alu_ctr),
    .function_code(function_code),
    .ALUop(ALUop)
  );

  
  
  initial begin
  
    ALUop = 3'b111; function_code = 6'b000100;
    #10;
    $display("and R-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

    ALUop = 3'b111; function_code = 6'b000101;
    #10;
    $display("or R-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

    ALUop = 3'b111; function_code = 6'b000111;
    #10;
    $display("slt R-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

    ALUop = 3'b111; function_code = 6'b000010;
    #10;
    $display("add R-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

    ALUop = 3'b111; function_code = 6'b000011;
    #10;
    $display("sub R-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);
	 
	 

    ALUop = 3'b000; function_code = 6'b000000;
    #10;
    $display("andi I-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

    ALUop = 3'b001; function_code = 6'b000000;
    #10;
    $display("ori I-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

    ALUop = 3'b100; function_code = 6'b000000;
    #10;
    $display("slti I-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

    ALUop = 3'b101; function_code = 6'b000000;
    #10;
    $display("addi-lw-sw I-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

    ALUop = 3'b110; function_code = 6'b000000;
    #10;
    $display("subi-beq-bne I-Type:");
    $display("ALUop=%3b, function_code=%6b, alu_ctr=%3b", ALUop, function_code, alu_ctr);

	 
  end
  





endmodule

