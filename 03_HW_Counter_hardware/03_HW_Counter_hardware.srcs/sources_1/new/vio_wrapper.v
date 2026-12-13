`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/03/2026 08:22:55 PM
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
    wire rst, UP;
    wire [4:0] count;
    vio_0 vio (.clk(clk_100M), .probe_in0(count), .probe_out0(rst), .probe_out1(UP));
    top_counter vioctl(.clk_100M(clk_100M), .rst(rst), .UP(UP), .count(count));
endmodule


