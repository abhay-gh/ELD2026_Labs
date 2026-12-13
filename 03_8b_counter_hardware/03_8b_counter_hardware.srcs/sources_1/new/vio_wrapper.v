`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/01/2026 10:21:15 AM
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
    wire rst;
    wire [7:0] count;
    vio_0 viow (.clk(clk_100M), .probe_in0(count), .probe_out0(rst));
    top_counter viotc(.clk_100M(clk_100M), .rst(rst), .count(count));
endmodule
