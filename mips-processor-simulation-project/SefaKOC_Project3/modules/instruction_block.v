

module instruction_block (
    output reg [31:0] instruction,
    input [31:0] pc
);

    reg [31:0] all_instructions [0:31];
	 
	always @(*) begin
        $readmemb("instructions.mem", all_instructions);
        instruction = all_instructions[pc/4];  // Assign to temp variable
    end



endmodule

