`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/15/2026 11:22:36 AM
// Design Name: 
// Module Name: top_fsm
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


module top_counter(
    input clk_100M, 
    input rst, 
    input pause, 
    output [5:0] seq_out, 
    output [2:0] ps
);
    wire clk, clk_8M;
    
    // CMT configured to ~50.33 MHz output
    clk_wiz_0 cmt(.clk_out1(clk_8M), .clk_in1(clk_100M));
    clk_div_rtl cd(.clk_8M(clk_8M), .clk(clk));
    
    seq_gen_2_50 sg(
        .clk(clk), 
        .rst(rst), 
        .pause(pause), 
        .seq_out(seq_out), 
        .FSM_state(ps)
    );
endmodule
