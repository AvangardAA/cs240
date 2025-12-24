`timescale 1ns/1ns

module task5_tb;

	logic signed [3:0] a, b;
	logic signed [7:0] dout;
	
	task5 DUT(
		.a(a),
		.b(b),
		.dout(dout)
	);
	
	initial begin
		a = 4'b1111; b = 4'b0111;
		#10;
		a = 4'b0111; b = 4'b0111;
		#10;
		$stop;
		
	end
endmodule