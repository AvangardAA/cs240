module task4(
	input [6:0] din,
	output wire dout
	);
	
	wire [2:0] count;
	
	assign count = din[0] + din[1] + din[2] + din[3] + din[4] + din[5] + din[6];
	
	assign dout = (count >= 3'd4);
	
endmodule