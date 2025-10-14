`timescale 1ns/1ps

module u_4_divider_tb;

	logic [3:0] operand_1, operand_2;
	logic [3:0] q, r;
	
	u_4_divider DUT (
		.operand_1(operand_1),
		.operand_2(operand_2),
		.q(q),
		.r(r)
		);
		
	initial begin
		operand_1 = 4'b0110; operand_2 = 4'b0011;
		#10;
		operand_1 = 4'b0111; operand_2 = 4'b0111;
		#10;
		operand_1 = 4'b0111; operand_2 = 4'b0101;
		#10;
		$stop;
	end
	
endmodule