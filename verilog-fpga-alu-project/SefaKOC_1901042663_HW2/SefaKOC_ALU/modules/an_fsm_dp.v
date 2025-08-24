
module an_fsm_dp(
	input CLK,
	input we,
	input [31:0] a,
	input [31:0] b,
	output x,
	output reg [31:0] dp_out
);


wire [31:0] res;


wire c_out;



cla_sub_32bit dp_sub0(.result(res), .c_out(c_out), .a(a), .b(b), .c_in(1'b0));

buf i3(x, res[31]);


always @(posedge CLK)
	begin
	if(we)
		dp_out <= res;
	else
		dp_out <= a;
	end
	
endmodule

