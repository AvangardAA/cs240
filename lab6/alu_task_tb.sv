`timescale 1ns/1ps

module alu_task_tb;
    logic [31:0] operand_1, operand_2;
    logic [2:0]  alu_ctrl;
    logic [31:0] result;
    logic [3:0]  flags;

    alu_task DUT (
        .operand_1(operand_1),
        .operand_2(operand_2),
        .alu_ctrl(alu_ctrl),
        .result(result),
        .flags(flags)
    );

    initial begin
        operand_1 = 32'd10;
        operand_2 = 32'd5;
        alu_ctrl = 3'b000;
        #10;

        operand_1 = 32'd10;
        operand_2 = 32'd20;
        alu_ctrl = 3'b001;
        #10;

        operand_1 = 32'hFF00FF00;
        operand_2 = 32'h0F0F0F0F;
        alu_ctrl = 3'b010;
        #10;

        operand_1 = 32'hFF00FF00;
        operand_2 = 32'h0F0F0F0F;
        alu_ctrl = 3'b011;
        #10;

        operand_1 = -32'sd5;
        operand_2 = 32'sd3;
        alu_ctrl = 3'b101;
        #10;

        operand_1 = 32'sd10;
        operand_2 = -32'sd3;
        alu_ctrl = 3'b101;
        #10;

        operand_1 = 32'd5;
        operand_2 = -32'd5;
        alu_ctrl = 3'b000;
        #10;

        $stop;
    end

endmodule