`timescale 1ns/1ns

module task3_tb;

	logic [23:0] din;
	logic [3:0] sel;
	logic [1:0] dout;
	
	task3 DUT(
		.din(din),
		.sel(sel),
		.dout(dout)
	);
	
	initial begin
		for (int i = 0; i < 12; i++) begin
			din[i * 2 +: 2] = i[1:0];
		end
		
		for (int i = 0; i < 12; i++) begin
			sel = i;
			#10;
		end
		
		#10;
		sel = 4'd12;
		#10;
		
		$stop;
		
	end
endmodule