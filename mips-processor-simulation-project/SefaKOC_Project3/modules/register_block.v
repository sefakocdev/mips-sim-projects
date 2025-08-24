

module register_block (
	output reg [31:0] read_data1,
	output reg [31:0] read_data2,
	input [31:0] write_data,
	input [4:0] read_reg1,
	input [4:0] read_reg2,
	input [4:0] write_reg,
	input regWrite
);


    reg [31:0] instruction_memory [0:1023];

	always @(*) begin
	
		$readmemb("registers.mem", instruction_memory);
		read_data1 = instruction_memory[read_reg1];
		read_data2 = instruction_memory[read_reg2];
		
	end

	
	always @(write_data) begin
		  
		if(regWrite == 1) begin
			instruction_memory[write_reg] = write_data;
			$writememb("registers.mem", instruction_memory);
		end
		
		
	end






endmodule

