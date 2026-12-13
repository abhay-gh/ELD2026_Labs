`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/15/2026 09:49:47 AM
// Design Name: 
// Module Name: pb_clk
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


module PB_clock(
    input Clk_1_5Hz,
    input din0,
    input din1,
    output reg Clk_pb
);

wire Inp_pulse;
// The pulse happens if EITHER the '0' button or '1' button is pressed
assign Inp_pulse = din0 | din1;

always @(posedge Clk_1_5Hz)
    Clk_pb <= Inp_pulse;

endmodule

