
module memory_block (
    output reg [31:0] read_data,
    input [17:0] address,
    input [31:0] write_data,
    input memRead,
    input memWrite
);

    reg [31:0] registers [0:31];
	 
	 
	 

    always @(address) begin
        if (memRead == 1) begin
            $readmemb("memory.mem", registers);
            read_data = registers[address];
        end
        if (memWrite == 1) begin
            $readmemb("memory.mem", registers);
            registers[address] = write_data;
            $writememb("memory.mem", registers);
        end
    end

endmodule

