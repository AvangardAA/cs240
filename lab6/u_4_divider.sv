module u_4_divider(
	input logic [3:0] operand_1, operand_2,
	output logic [3:0] q, r
	);
	
	logic [4:0] part_r, d;
	
	always_comb begin
		q = 4'd0;
		part_r = 5'd0;
		
		for (int i = 3; i >= 0; i--) begin
			part_r = {part_r[3:0], operand_1[i]};
			d = part_r - {1'b0, operand_2};
			if (d[4]) q[i] = 1'b0;
			else begin
				q[i] = 1'b1;
				part_r = d;
			end
		end
		r = part_r[3:0];
	end

endmodule