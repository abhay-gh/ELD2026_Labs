`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/01/2026 09:55:10 AM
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


module top_counter(input clk_100M, input rst, output [7:0] count);
    wire clk, clk_8M;
    clk_wiz_0 cmt(.clk_out1(clk_8M),.clk_in1(clk_100M));
    clk_div_rtl cd(.clk_8M(clk_8M), .clk(clk));
    counter_8b ctr(.clk(clk), .rst(rst), .count(count));
endmodule
