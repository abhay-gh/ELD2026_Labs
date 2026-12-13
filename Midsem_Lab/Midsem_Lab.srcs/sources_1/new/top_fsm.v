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
    input [9:0] din, 
    output [3:0] ps, 
    output Allowed
);
    wire clk, clk_8M, Clk_pb;
    
    clk_wiz_0 cmt(.clk_out1(clk_8M), .clk_in1(clk_100M));
    clk_div_rtl cd(.clk_8M(clk_8M), .clk(clk));
    
    PB_clock pb(.Clk_1Hz(clk), .Inp(din), .Clk_pb(Clk_pb));
    
    digital_lock_fsm fsm(
        .Clk_pb(Clk_pb), 
        .rst(rst), 
        .Inp(din), 
        .Allowed(Allowed), 
        .FSM_state(ps)
    );
endmodule