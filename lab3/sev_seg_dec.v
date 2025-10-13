module sev_seg_dec(
	input [3:0] enc_input,
	output reg [7:0] dec_output
	);
	
	always @* begin
		case (enc_input)
			4'b0000:
				dec_output = 8'b00000010;
			4'b0001:
				dec_output = 8'b10011110;
			4'b0010:
				dec_output = 8'b00100100;
			4'b0011:
				dec_output = 8'b00001100;
			4'b0100:
				dec_output = 8'b10011000;
			4'b0101:
				dec_output = 8'b01001000;
			4'b0100:
				dec_output = 8'b01000000;
			4'b0100:
				dec_output = 8'b00011110;
			4'b0100:
				dec_output = 8'b00000000;
			4'b0100:
				dec_output = 8'b00001000;
			4'b0100:
				dec_output = 8'b00010000;
			4'b0100:
				dec_output = 8'b11000000;
			4'b0100:
				dec_output = 8'b01100010;
			4'b0100:
				dec_output = 8'b10000100;
			4'b0100:
				dec_output = 8'b01100000;
			4'b0100:
				dec_output = 8'b01110000;
		endcase
	end

endmodule