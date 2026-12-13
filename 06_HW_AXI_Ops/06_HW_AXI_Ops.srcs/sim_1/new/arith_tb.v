`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2026 01:42:11 AM
// Design Name: 
// Module Name: arith_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module tb_top_arith();

    reg clk;
    reg x_valid, y_valid, z_ready;
    reg [31:0] x, y;
    wire z_valid, x_ready, y_ready;
    wire [31:0] z;

    // Instantiate Design Under Test
    top_arith t1 (
        .clk(clk),
        .x(x), .x_valid(x_valid), .x_ready(x_ready),
        .y(y), .y_valid(y_valid), .y_ready(y_ready),
        .z(z), .z_valid(z_valid), .z_ready(z_ready)
    );

    // 100 MHz Clock Generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize Signals
        clk = 0;
        x_valid = 0;
        y_valid = 0;
        x = 0;
        y = 0;
        z_ready = 1;

        #10;
        @(posedge clk);

        // Transaction 1: x = 4.0, y = e (2.7182817)
        x <= 32'b01000000100000000000000000000000; // 4.0
        y <= 32'b01000000001011011111100001010100; // e
        x_valid <= 1;
        y_valid <= 1;

        @(posedge clk);
        x_valid <= 0;
        y_valid <= 0;

        // Wait until Transaction 1 completes (z_valid goes 1)
        @(posedge z_valid);

        // Transaction 2: x = 9.0, y = e (2.7182817)
        @(posedge clk);
        x <= 32'b01000001000100000000000000000000; // 9.0
        y <= 32'b01000000001011011111100001010100; // e
        x_valid <= 1;
        y_valid <= 1;

        @(posedge clk);
        x_valid <= 0;
        y_valid <= 0;

        // Wait until Transaction 2 completes (z_valid goes 1)
        @(posedge z_valid);

        // Advance 1 clock edge so z_valid = 1 is captured cleanly on the waveform, then finish
        @(posedge clk);
        $finish;
    end

endmodule