

module mips_testbench();

  reg clock;
  
  // Instantiate MIPS module
  mips mipstb (
    .clock(clock)
  );


	initial begin 
		clock = 1'b0;
		forever #10 clock = ~clock;
	end
	


endmodule
