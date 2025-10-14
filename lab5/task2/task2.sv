module task2(
	input logic clk, reset, ready, add_sub,
	input logic [3:0] a, b,
	output logic [3:0] out_res,
	output logic out_valid
	);
	
	typedef enum logic [1:0] {INIT, RDY, ADD, SUB} st_type;
	
	st_type state, nextstate;
	
	always_ff @(posedge clk or posedge reset)
		if (reset) state <= INIT;
		else state <= nextstate;
		
	always_comb begin
		case (state)
			INIT: nextstate = (ready ? RDY : INIT);
			RDY: nextstate = (add_sub ? ADD : SUB);
			ADD: nextstate = INIT;
			SUB: nextstate = INIT;
			default: nextstate = INIT;
		endcase
	end
		
	always_ff @(posedge clk or posedge reset) begin
		if (reset) begin
			out_res <= 4'b0000;
			out_valid <= 1'b0;
		end
		else begin
			case (state)
				ADD: begin
					out_res <= a + b;
					out_valid <= 1'b1;
				end
				SUB: begin
					out_res <= a - b;
					out_valid <= 1'b1;
				end
				default: begin
					out_res <= 4'b0000;
					out_valid <= 1'b0;
				end
			endcase
		end
	end
	
endmodule