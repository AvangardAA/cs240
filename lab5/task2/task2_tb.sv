`timescale 1ns / 1ps

module task2_tb;
    logic clk, reset, ready, add_sub;
    logic [3:0] a, b;
    logic [3:0] out_res;
    logic out_valid;

    task2 DUT (
        .clk(clk),
        .reset(reset),
        .ready(ready),
        .add_sub(add_sub),
        .a(a),
        .b(b),
        .out_res(out_res),
        .out_valid(out_valid)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        reset = 1;
        ready = 0;
        add_sub = 0;
        a = 0;
        b = 0;

        #20;
        reset = 0;

        @(negedge clk);
        a = 4'd5;
        b = 4'd3;
        add_sub = 1;
        ready = 1;

        @(negedge clk);
        ready = 0;

        @(negedge clk);
        @(negedge clk);

        @(negedge clk);
        a = 4'd10;
        b = 4'd6;
        add_sub = 0;
        ready = 1;

        @(negedge clk);
        ready = 0;

        @(negedge clk);
        @(negedge clk);

        $stop;
    end

endmodule
