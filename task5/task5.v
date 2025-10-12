module task5(
	input signed [3:0] a, b,
	output reg signed [7:0] dout
	);
	
	always @(*) begin
		if (a < 0 || b < 0) begin
			dout = a + b;
		end
		else begin
			dout = a * b;
		end
	end
	
endmodule