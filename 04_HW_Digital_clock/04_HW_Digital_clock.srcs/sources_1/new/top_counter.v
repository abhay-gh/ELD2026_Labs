`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2026 04:22:06 PM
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


module top_counter(input clk_100M, input rst, output [5:0] sec, output [5:0] min);
    wire clk_8M,clk;
    clk_wiz_0 cmt(.clk_out1(clk_8M),.clk_in1(clk_100M));
    clk_div_rtl cd(.clk_8M(clk_8M),.clk(clk));
    dig_clk dc(.clk(clk), .rst(rst), .sec(sec), .min(min));
endmodule

