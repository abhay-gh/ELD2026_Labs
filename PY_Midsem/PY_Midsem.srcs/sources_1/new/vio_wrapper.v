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
    wire rst, detect, din0, din1;
    wire [3:0] ps;
    
    vio_0 v1 (
      .clk(clk_100M),         
      .probe_in0(detect),     
      .probe_in1(ps),         
      .probe_out0(din0),       // VIO toggle to input a '0'
      .probe_out1(din1),       // VIO toggle to input a '1'
      .probe_out2(rst)         // VIO toggle for reset
    );
    
    top_fsm f1(.clk_100M(clk_100M), .rst(rst), .din0(din0), .din1(din1), .detect(detect), .ps(ps));
endmodule
