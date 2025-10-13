module alu_task(
	input logic [31:0] operand_1, operand_2,
	input logic [2:0] alu_ctrl,
	output logic [31:0] result,
	output logic [3:0] flags
	);
	
	logic v, c, n, z;
	
	logic [31:0] add_res, sub_res;
	
	assign add_res = operand_1 + operand_2;
	assign sub_res = operand_1 - operand_2;
	
	always_comb begin
		case (alu_ctrl)
			3'b000: result = add_res;
			3'b001: result = sub_res;
			3'b010: result = operand_1 & operand_2;
			3'b011: result = operand_1 | operand_2;
			3'b101: result = ($signed(operand_1) < $signed(operand_2)) ? 32'd1 : 32'd0;
			default: result = 32'd0;
		endcase
	end
	
	always_comb begin
		z = (result == 32'd0);
		n = result[31];
		c = (alu_ctrl == 3'b000) ? (operand_1 + operand_2) > 32'hFFFFFFFF : (alu_ctrl == 3'b001) ? (operand_1 < operand_2) : 1'b0;
		
		case (alu_ctrl)
			3'b000: v = (~operand_1[31] & ~operand_2[31] & result[31]) | (operand_1[31] & operand_2[31] & ~result[31]);
			3'b001: v = (~operand_1[31] & operand_2[31] & result[31]) | (operand_1[31] & ~operand_2[31] & ~result[31]);
			default: v = 1'b0;
		endcase
		
		flags = {n, z, c, v};
	end
	
endmodule