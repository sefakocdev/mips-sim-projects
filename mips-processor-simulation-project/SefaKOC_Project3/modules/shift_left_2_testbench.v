

module shift_left_2_testbench();

	reg [31:0] address;
	wire [31:0] shifted_address;


	shift_left_2 sl2tb(
		.shifted_address(shifted_address),
		.address(address)
	);
  
  
  initial begin
  
    address = 32'b11111111111111111000000000000001;
    #10;
    $display("address=%32b, shifted_address=%32b", address, shifted_address);
	 
    address = 16'b11111111111111110111111111111111;
    #10;
    $display("address=%32b, shifted_address=%32b", address, shifted_address);
	 
    address = 16'b11111111111111111010101010101010;
    #10;
    $display("address=%32b, shifted_address=%32b", address, shifted_address);
	 
  end














endmodule

