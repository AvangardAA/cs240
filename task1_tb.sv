`timescale 1ns/1ns

module task1_tb;

	logic [7:0] din;
	logic [2:0] dout;
	logic more_than;
	
	task1 DUT(
		.din(din),
		.dout(dout),
		.more_than(more_than)
	);
	
	initial begin
		din = 8'b10000000;
		#10;
		din = 8'b10100000;
		#10;
		din = 8'b0110000;
		#10;
		din = 8'b0010000;
		#10;
		
		$stop;
		
	end
endmodule