
module an_fsm_cu(
	input reset,
	input CLK,
	input x,
	input [31:0] a,
	input [31:0] dp_out,
	output reg we,
	output reg [31:0] nexta,
	output reg [31:0] result

);
reg [1:0] curr_state, next_state;

localparam 	SUB 	= 2'b00,
				COMP	= 2'b01,
				SMALL = 2'b10,
				LARGE	= 2'b11;
				
				
//State Registers			
always @(posedge CLK)
	begin
	if(reset)
		begin
		nexta = a;
		curr_state <= SUB;
		end
	else
		begin
		nexta = dp_out;
		curr_state <= next_state;
		end
	end
	

//Next State Logic
always @(posedge CLK)
	begin
	case(curr_state)
	SUB: 	begin
			next_state = COMP;
			end
	
	COMP: begin
			if(x)
				next_state = SMALL;
			else
				next_state = SUB;
			end
	
	SMALL: begin
			 end
	
	endcase
	end
	
//Output Logic
always @(posedge CLK)
	begin
		we = 1'b0;
	case(curr_state)
	SUB: 	begin
			we = 1'b1;
//		result <= dp_out;
			end
	
	COMP: begin
			we = 1'b0;
//		result <= dp_out;
			end
	
	SMALL: begin
		result <= dp_out;
			 end
	
	
	endcase
	end
	

	



endmodule


