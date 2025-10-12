`timescale 1ns/1ns

module task4_tb;

	logic [6:0] din;
	logic dout;
	
	task4 DUT(
		.din(din),
		.dout(dout)
	);
	
	initial begin
		din = 7'b1111000;
		#10;
		din = 7'b1111100;
		#10;
		din = 7'b1110000;
		#10;
		$stop;
		
	end
endmodule