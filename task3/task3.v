module task3 (
	input [23:0] din,
	input [3:0] sel,
	output reg [1:0] dout
	);
	
	always @(*) begin
		case (sel)
			4'd0: dout = din[1:0];
			4'd1: dout = din[3:2];
			4'd2: dout = din[5:4];
			4'd3: dout = din[7:6];
			4'd4: dout = din[9:8];
			4'd5: dout = din[11:10];
			4'd6: dout = din[13:12];
			4'd7: dout = din[15:14];
			4'd8: dout = din[17:16];
			4'd9: dout = din[19:18];
			4'd10: dout = din[21:20];
			4'd11: dout = din[23:22];
			default: dout = 2'b11;
		endcase
	end
	
endmodule