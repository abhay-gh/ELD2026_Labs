`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/03/2026 08:19:02 PM
// Design Name: 
// Module Name: top_counter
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

module top_counter(input clk_100M, input rst, input UP, output [4:0] count);
    wire clk, clk_8M;
    clk_wiz_0 clk_wiz_out1(.clk_8M(clk_8M), .clk_in1(clk_100M));
    clk_div_rtl cd(.clk_8M(clk_8M), .clk(clk));
    custom_counter ctr(.clk(clk), .UP(UP), .rst(rst), .count(count));
endmodule
