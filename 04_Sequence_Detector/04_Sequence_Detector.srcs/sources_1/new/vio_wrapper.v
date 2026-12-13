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
    wire clk, dout, din0, din1, rst;
    wire [2:0] ps;
    vio_0 v1(
      .clk(clk_100M),                // input wire clk
      .probe_in0(dout),    // input wire [0 : 0] probe_in0
      .probe_in1(ps),    // input wire [2 : 0] probe_in1
      .probe_out0(din0),  // output wire [0 : 0] probe_out0
      .probe_out1(din1),  // output wire [0 : 0] probe_out1
      .probe_out2(rst)  // output wire [0 : 0] probe_out2
    );
    top_fsm f1(.clk_100M(clk_100M), .rst(rst), .din0(din0), .din1(din1), .ps(ps), .dout(dout));
endmodule
