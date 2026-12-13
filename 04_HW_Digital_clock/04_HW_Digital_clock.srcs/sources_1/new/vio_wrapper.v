`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2026 04:21:14 PM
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
    wire [5:0] sec, min;
    top_counter tc(.clk_100M(clk_100M), .rst(rst), .sec(sec), .min(min));
    vio_0 vw(.clk(clk_100M), .probe_in0(sec), .probe_in1(min), .probe_out0(rst));
endmodule
