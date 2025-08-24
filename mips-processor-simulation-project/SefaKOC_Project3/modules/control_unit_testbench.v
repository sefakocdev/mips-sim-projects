
module control_unit_testbench();

  // Parameters
  reg [5:0] opcode;

  // Outputs
  wire regDst;
  wire branch;
  wire memRead;
  wire memWrite;
  wire [2:0] ALUop;
  wire ALUsrc;
  wire regWrite;
  wire jump;
  wire move;

  // Instantiate control_unit module
  control_unit cutb (
    .regDst(regDst),
    .branch(branch),
    .memRead(memRead),
    .memWrite(memWrite),
    .ALUop(ALUop),
    .ALUsrc(ALUsrc),
    .regWrite(regWrite),
    .jump(jump),
    .move(move),
    .opcode(opcode)
  );

  
  initial begin
    // Test 1: Add R-Type instruction
    opcode = 6'b000000; // Example R-Type opcode for Add
    #10; // Allow some time for outputs to stabilize
    $display("Test 1 - Add R-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 2: Subtract R-Type instruction
    opcode = 6'b000000; // Example R-Type opcode for Subtract
    #10;
    $display("Test 2 - Subtract R-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 3: Add Immediate I-Type instruction
    opcode = 6'b000010; // Example I-Type opcode for Add Immediate
    #10;
    $display("Test 3 - Add Immediate I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 4: Subtract Immediate I-Type instruction
    opcode = 6'b000011; // Example I-Type opcode for Subtract Immediate
    #10;
    $display("Test 4 - Subtract Immediate I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 5: AND R-Type instruction
    opcode = 6'b000000; // Example R-Type opcode for AND
    #10;
    $display("Test 5 - AND R-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 6: OR R-Type instruction
    opcode = 6'b000000; // Example R-Type opcode for OR
    #10;
    $display("Test 6 - OR R-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 7: AND Immediate I-Type instruction
    opcode = 6'b000100; // Example I-Type opcode for AND Immediate
    #10;
    $display("Test 7 - AND Immediate I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 8: OR Immediate I-Type instruction
    opcode = 6'b000101; // Example I-Type opcode for OR Immediate
    #10;
    $display("Test 8 - OR Immediate I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 9: Load Word I-Type instruction
    opcode = 6'b001000; // Example I-Type opcode for Load Word
    #10;
    $display("Test 9 - Load Word I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 10: Store Word I-Type instruction
    opcode = 6'b010000; // Example I-Type opcode for Store Word
    #10;
    $display("Test 10 - Store Word I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 11: Set on Less Than R-Type instruction
    opcode = 6'b000000; // Example R-Type opcode for Set on Less Than
    #10;
    $display("Test 11 - Set on Less Than R-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 12: Set on Less Than Immediate I-Type instruction
    opcode = 6'b000111; // Example I-Type opcode for Set on Less Than Immediate
    #10;
    $display("Test 12 - Set on Less Than Immediate I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 13: Branch on Equal I-Type instruction
    opcode = 6'b100011; // Example I-Type opcode for Branch on Equal
    #10;
    $display("Test 13 - Branch on Equal I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

    // Test 14: Branch on Not Equal I-Type instruction
    opcode = 6'b100111; // Example I-Type opcode for Branch on Not Equal
    #10;
    $display("Test 14 - Branch on Not Equal I-Type:");
    $display("regDst=%b, branch=%b, memRead=%b, memWrite=%b, ALUop=%b, ALUsrc=%b, regWrite=%b, jump=%b, move=%b",
             regDst, branch, memRead, memWrite, ALUop, ALUsrc, regWrite, jump, move);

  end


endmodule
