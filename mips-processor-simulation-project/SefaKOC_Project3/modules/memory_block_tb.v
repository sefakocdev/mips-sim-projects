		
module memory_block_tb();
    wire [31:0] read_data_tb;  // Declare as a wire for receiving output
    reg [17:0] address_tb;
    reg [31:0] write_data_tb;
    reg memRead_tb;
    reg memWrite_tb;

    // Instantiate the memory_block module
    memory_block mbtb (
        .read_data(read_data_tb),  // Now a wire to receive output
        .address(address_tb),
        .write_data(write_data_tb),
        .memRead(memRead_tb),
        .memWrite(memWrite_tb)
    );

    // Initial block to initialize inputs
	initial begin
//        // Initialize inputs

		#10 memRead_tb=0; memWrite_tb=0;  
		#10 address_tb = 10; memRead_tb= 1'b1;
		#10 $display("Reading from address %h: %b", address_tb, read_data_tb);
		
		#10 memRead_tb=0; memWrite_tb=0;
		#10 address_tb = 2;  write_data_tb = 5; memWrite_tb = 1'b1;
		$display("Writing %h to address %b", address_tb, write_data_tb);

		  
		  
		#10 memRead_tb=0; memWrite_tb=0;
		#10 address_tb = 3;  write_data_tb = 31; memWrite_tb = 1'b1;
		$display("Writing %h to address %b", address_tb, write_data_tb);
		  
		#10 memRead_tb=0; memWrite_tb=0;
		#10 address_tb = 2;  write_data_tb = 63; memRead_tb= 1'b1;
		#10 $display("Reading from address %h: %b", address_tb, read_data_tb);
		  
    end

endmodule
