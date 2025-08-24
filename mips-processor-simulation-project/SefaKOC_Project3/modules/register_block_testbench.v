

module register_block_testbench ();

	reg [31:0] write_data;
	reg [4:0] read_reg1, read_reg2, write_reg;
	reg regWrite;
	wire [31:0] read_data1, read_data2;

	
	register_block rbtb (
		.read_data1(read_data1),
		.read_data2(read_data2),
		.write_data(write_data),
		.read_reg1(read_reg1),
		.read_reg2(read_reg2),
		.write_reg(write_reg),
		.regWrite(regWrite)
	);


	initial begin
	
		#100
	
		write_data = 32'b11111111111111110000000000000111;
		read_reg1 = 5'b00001;
		read_reg2 = 5'b00010;
		write_reg = 5'b00011;
		regWrite = 1;
		
		#100
		
		$display("\nTest-1 values:");
		$display("write_data-1 = %b", write_data);
		$display("read_reg1 = %b", read_reg1);
		$display("read_reg2 = %b", read_reg2);
		$display("write_reg = %b", write_reg);
		$display("regWrite = %b", regWrite);
		$display("read_data1 = %b", read_data1);
		$display("read_data2 = %b", read_data2);
		
		
		#100
		
		write_data = 0;
		read_reg1 = 5'b00100;
		read_reg2 = 5'b01000;
		write_reg = 5'b00101;
		regWrite = 0;
		

		#100
		
		$display("\nTest-2 values:");
		$display("write_data-1 = %b", write_data);
		$display("read_reg1 = %b", read_reg1);
		$display("read_reg2 = %b", read_reg2);
		$display("write_reg = %b", write_reg);
		$display("regWrite = %b", regWrite);
		$display("read_data1 = %b", read_data1);
		$display("read_data2 = %b", read_data2);
		
	 
	end

endmodule

