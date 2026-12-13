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


module top_fsm(
    input clk_100M, 
    input rst, 
    input din0, 
    input din1, 
    output [3:0] ps, 
    output detect
);
    wire clk, clk_8M, Clk_pb;
    
    clk_wiz_0 cmt(.clk_out1(clk_8M), .clk_in1(clk_100M));
    clk_div_rtl cd(.clk_8M(clk_8M), .clk(clk));
    
    // Instantiate PB_clock
    PB_clock pb(.Clk_1_5Hz(clk), .din0(din0), .din1(din1), .Clk_pb(Clk_pb));
    
    // FSM
    seq_det_000111000 fsm(.Clk_pb(Clk_pb), .rst(rst), .din0(din0), .din1(din1), .detect(detect), .FSM_state(ps));
endmodule
