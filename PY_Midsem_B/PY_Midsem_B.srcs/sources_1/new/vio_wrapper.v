`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/15/2026 11:20:41 AM
// Design Name: 
// Module Name: vio_wrapper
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


module vio_wrapper(input clk_100M);
    wire rst, pause;
    wire [5:0] seq_out;
    wire [2:0] ps;
    
    // VIO core instantiation
    vio_0 vw (
      .clk(clk_100M),
      .probe_in0(seq_out),   // 6-bit output to display sequence (2, 20, 3, 30, ...)
      .probe_in1(ps),        // 3-bit output to monitor present state
      .probe_out0(rst),      // 1-bit reset control
      .probe_out1(pause)     // 1-bit pause control
    );
    
    top_counter tc(
        .clk_100M(clk_100M), 
        .rst(rst), 
        .pause(pause), 
        .seq_out(seq_out), 
        .ps(ps)
    );
endmodule
