


module instruction_block_testbench();

	reg [31:0] pc;
	wire [31:0] instruction;

    // Instantiate the memory_block module
	instruction_block dut (
		.instruction(instruction),
		.pc(pc)
	);
	 
	 

    // Initial block to initialize inputs
	initial begin
//        // Initialize inputs

		#10 pc=0; 
		#10 $display("Reading instruction pc:%h -> %b", pc, instruction);
		
		#10 pc=4; 
		#10 $display("Reading instruction pc:%h -> %b", pc, instruction);

		#10 pc=8; 
		#10 $display("Reading instruction pc:%h -> %b", pc, instruction);
		  
		#10 pc=12; 
		#10 $display("Reading instruction pc:%h -> %b", pc, instruction);
		  
    end

endmodule
