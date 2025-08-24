

module alu_control(
	output [2:0] alu_ctr,
	input [5:0] function_code,
	input [2:0] ALUop
);


wire [5:0] function_code_not;
wire [2:0] ALUop_not;

wire r_type, r_type_not;
wire r_and, r_add, r_sub, r_or;
wire i_andi, i_ori, i_slti, i_addi_lw_sw, i_subi_beq_bne;


not opcode_not0(ALUop_not[0], ALUop[0]);
not opcode_not1(ALUop_not[1], ALUop[1]);
not opcode_not2(ALUop_not[2], ALUop[2]);


// take not of func
not func_not0(function_code_not[0], function_code[0]);
not func_not1(function_code_not[1], function_code[1]);
not func_not2(function_code_not[2], function_code[2]);
not func_not3(function_code_not[3], function_code[3]);
not func_not4(function_code_not[4], function_code[4]);
not func_not5(function_code_not[5], function_code[5]);




// determine r_type
// r_type -> ALUop = 010
and is_r_type(r_type, ALUop[2], ALUop[1], ALUop[0]);
not not_r_type(r_type_not, r_type);

//  r_type instructions
and is_r_add(r_add, r_type, function_code_not[5], function_code_not[4], function_code_not[3], function_code_not[2], function_code[1], function_code_not[0]);
and is_r_sub(r_sub, r_type, function_code_not[5], function_code_not[4], function_code_not[3], function_code_not[2], function_code[1], function_code[0]);
and is_r_and(r_and, r_type, function_code_not[5], function_code_not[4], function_code_not[3], function_code[2], function_code_not[1], function_code_not[0]);
and is_r_or(r_or, r_type, function_code_not[5], function_code_not[4], function_code_not[3], function_code[2], function_code_not[1], function_code[0]);
and is_r_slt(r_slt, r_type, function_code_not[5], function_code_not[4], function_code_not[3], function_code[2], function_code[1], function_code[0]);



// i type instructions
and is_andi(i_andi, r_type_not, ALUop_not[2], ALUop_not[1], ALUop_not[0]);
and is_ori(i_ori, r_type_not, ALUop_not[2], ALUop_not[1], ALUop[0]);
and is_slti(i_slti, r_type_not, ALUop[2], ALUop_not[1], ALUop_not[0]);
and is_addilwsw(i_addi_lw_sw, r_type_not, ALUop[2], ALUop_not[1], ALUop[0]);
and is_subibeqbne(i_subi_beq_bne, r_type_not, ALUop[2], ALUop[1], ALUop_not[0]);

and is_move(i_move, r_type_not, ALUop_not[2], ALUop[1], ALUop_not[0]);



// ALUop[2]
or alu_output2(alu_ctr[2], r_slt, r_add, r_sub, i_slti, i_slti, i_addi_lw_sw, i_subi_beq_bne, i_move);

// ALUop[1]
or alu_output1(alu_ctr[1], r_sub, i_subi_beq_bne, i_move);

// ALUop[0]
or alu_output0(alu_ctr[0], r_or, r_add, i_ori, i_addi_lw_sw, i_move);


endmodule




