module mod_fsm(
	input [31:0] a,
	input [31:0] b,
	input reset,
	input CLK,
	output [31:0]result
);

wire wx, wwe, ws;

wire [31:0] nexta;
wire [31:0] dp_out;

mod_cu control(
	.reset(reset),
	.CLK(CLK),
	.x(wx),
	.a(a),
	.dp_out(dp_out),
	.we(wwe),
	.nexta(nexta),
	.result(result)
);

mod_dp datapath(
	.CLK(CLK),
	.we(wwe),
	.a(nexta),
	.b(b),
	.x(wx),
	.dp_out(dp_out)
);


endmodule
