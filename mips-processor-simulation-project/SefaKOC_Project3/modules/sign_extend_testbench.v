

module sign_extend_testbench();

	reg [15:0] imm;
	wire [31:0] sign_ext_imm;


	sign_extend setb(
		.sign_ext_imm(sign_ext_imm),
		.imm(imm)
	);
  
  
  initial begin
  
    imm = 16'b1000000000000001;
    #10;
    $display("imm=%16b, sign_ext_imm=%32b", imm, sign_ext_imm);
	 
    imm = 16'b0111111111111111;
    #10;
    $display("imm=%16b, sign_ext_imm=%32b", imm, sign_ext_imm);
	 
    imm = 16'b1010101010101010;
    #10;
    $display("imm=%16b, sign_ext_imm=%32b", imm, sign_ext_imm);
	 
  end

  
endmodule

