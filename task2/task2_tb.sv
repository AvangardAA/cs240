`timescale 1ns/1ns

module task2_tb;

	logic signed [3:0] a, b;
	logic dout, dout_eq;
	
	task2 DUT(
		.a(a),
		.b(b),
		.dout(dout),
		.dout_eq(dout_eq)
	);
	
	initial begin
		a = 4'b1111; b = 4'b0111;
		#10;
		a = 4'b0111; b = 4'b0111;
		#10;
		a = 4'b0111; b = 4'b0000;
		#10;
		
		$stop;
		
	end
endmodule