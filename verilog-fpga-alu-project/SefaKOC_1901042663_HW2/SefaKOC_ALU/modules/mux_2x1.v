
module mux_2x1(output result, input a, input b, input s);

	wire notS;
	wire temp1,temp2;

	not not1x(notS, s);
	and and1x(temp1, a, notS);
	and and2x(temp2, b, s);
	or or1x(result, temp1, temp2);

endmodule