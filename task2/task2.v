module task2(
	input signed [3:0] a, b,
	output reg dout, dout_eq
	);
	
	always @(*) begin
		if (a > b) begin
			dout = 0;
			dout_eq = 0;
		end
		else if (a == b) begin
			dout = 0;
			dout_eq = 1;
		end
		else begin
			dout = 1;
			dout_eq = 0;
		end
	end
	
endmodule