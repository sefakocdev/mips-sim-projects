module mod_testbench();

reg [31:0] a;
reg [31:0] b;
wire [31:0]result;

mod mod0(
	.a(a),
	.b(b),
	.result(result)
);

initial	
	begin
	a = 32'd104 ; //a
	b = 32'd11; //b
	
	#500000 $display("Time=%0t a=%d b=%d result=%d", $time, a, b, result);
	
	end
	
endmodule
