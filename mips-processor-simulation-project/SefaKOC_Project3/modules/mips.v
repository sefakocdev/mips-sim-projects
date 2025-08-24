					

module mips (
    input clock
);

    // Declare internal signals and wires
	 reg [31:0] pc, first_pc, write_data;
    wire [31:0] instruction, read_data1, read_data2, alu_result, read_data, sign_ext_imm, shifted_address;
    wire [4:0] read_reg1, read_reg2, write_reg;
    wire regDst, branch, memRead, memWrite, jump, move, regWrite, zero_bit;
    wire [2:0] ALUop, alu_ctr;
    wire ALUsrc;

	 
    initial begin 
		first_pc = 0;
    end
	
	 
	instruction_block inst_block (
		.instruction(instruction),
		.pc(pc)
	);
	 
	 	 
	control_unit ctrl_unit (
		.regDst(regDst),
		.branch(branch),
		.memRead(memRead),
		.memWrite(memWrite),
		.ALUop(ALUop),
		.ALUsrc(ALUsrc),
		.regWrite(regWrite),
		.jump(jump),
		.move(move),
		.opcode(instruction[31:26])
	);
	
	
	register_block reg_block (
		.read_data1(read_data1),
		.read_data2(read_data2),
		.write_data({memRead ? read_data : alu_result}),
		.read_reg1(instruction[25:21]),
		.read_reg2(instruction[20:16]),
		.write_reg({regDst ? instruction[15:11] : instruction[20:16]}),
		.regWrite(regWrite)
	);	 
		
		 
	alu alu_unit (
		.alu_result(alu_result),
		.zero_bit(zero_bit),
		.alu_src1(read_data1),
		.alu_src2({ALUsrc ? sign_ext_imm : read_data2}),
		.alu_ctr(alu_ctr)
	);
	 
	 
	alu_control alu_ctrl (
		.alu_ctr(alu_ctr),
		.function_code(instruction[5:0]),
		.ALUop(ALUop)
	);
	 
	 
	sign_extend sign_ext (
		.sign_ext_imm(sign_ext_imm),
		.imm(instruction[15:0])
	);
	
	
	shift_left_2 shift_left (
		.shifted_address(shifted_address),
		.address(sign_ext_imm)
	);
	 
	 

	
		 
//		.address(alu_result[17:0]),
	 
	memory_block mem_block (
		.read_data(read_data),
		.address(alu_result[17:0]),
		.write_data(read_data2),
		.memRead(memRead),
		.memWrite(memWrite)
	);	 
	 
	 
	 
	 
	 
	always @(posedge clock) begin
		if (first_pc == 0) begin
			pc <= 32'b0;
			first_pc <= 1;

			end else begin
			
			pc <= pc + 4;

		end
		
		
	end

	 
	 
endmodule
