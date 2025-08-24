
module control_unit(
	output regDst,
	output branch,
	output memRead,
	output memWrite,
	output [2:0] ALUop,
	output ALUsrc,
	output regWrite,
	output jump,
	output move,
	input [5:0] opcode
);



wire [5:0] opcode_not;
wire r_type, i_type;
wire addi, subi, andi, ori, lw, sw, slti, beq, bne;


not opcode_not0(opcode_not[0], opcode[0]);
not opcode_not1(opcode_not[1], opcode[1]);
not opcode_not2(opcode_not[2], opcode[2]);
not opcode_not3(opcode_not[3], opcode[3]);
not opcode_not4(opcode_not[4], opcode[4]);
not opcode_not5(opcode_not[5], opcode[5]);


and is_r_type(r_type, opcode_not[5], opcode_not[4], opcode_not[3], opcode_not[2], opcode_not[1], opcode_not[0]);


and is_addi(addi, opcode_not[5], opcode_not[4], opcode_not[3], opcode_not[2], opcode[1], opcode_not[0]);
and is_subi(subi, opcode_not[5], opcode_not[4], opcode_not[3], opcode_not[2], opcode[1], opcode[0]);
and is_andi(andi, opcode_not[5], opcode_not[4], opcode_not[3], opcode[2], opcode_not[1], opcode_not[0]);
and is_ori(ori, opcode_not[5], opcode_not[4], opcode_not[3], opcode[2], opcode_not[1], opcode[0]);
and is_lw(lw, opcode_not[5], opcode_not[4], opcode[3], opcode_not[2], opcode_not[1], opcode_not[0]);
and is_sw(sw, opcode_not[5], opcode[4], opcode_not[3], opcode_not[2], opcode_not[1], opcode_not[0]);
and is_slti(slti, opcode_not[5], opcode_not[4], opcode_not[3], opcode[2], opcode[1], opcode[0]);
and is_beq(beq, opcode[5], opcode_not[4], opcode_not[3], opcode_not[2], opcode[1], opcode[0]);
and is_bne(bne, opcode[5], opcode_not[4], opcode_not[3], opcode[2], opcode[1], opcode[0]);

// jump ins
and is_jump(jump, opcode[5], opcode[4], opcode[3]);

// move ins
and is_move(move, opcode[5], opcode_not[4], opcode_not[3], opcode_not[2], opcode_not[1], opcode_not[0]);




or is_i_type(i_type, addi, subi, andi, ori, lw, sw, slti, beq, bne);



or or_aluop0(ALUop[0], ori, addi, lw, sw, r_type);
or or_aluop1(ALUop[1], subi, beq, bne, r_type, move);
or or_aluop2(ALUop[2], slti, addi, lw, sw, subi, beq, bne, r_type);



// reg_dest is true, if r_type is true, 
and is_reg_dest(regDst, r_type);

// branch is true, if bne or beq is true
or is_branch(branch, bne, beq);

// mem_read is true, if lw is true
and is_mem_read(memRead, lw, 1'b1);

// mem_to_reg is true, if lw is true
and is_mem_to_reg(mem_to_reg, lw, 1'b1);

// mem_write is true, if sw is true
and is_mem_write(memWrite, sw, 1'b1);

// aluSrc is true, if r_type is false 
nor is_alu_src(ALUsrc, r_type, move);

// reg_write is true, if a operation is not beq, bne nor sw
or is_reg_write(regWrite, r_type, addi, subi, andi, ori, lw, slti, move);



endmodule

