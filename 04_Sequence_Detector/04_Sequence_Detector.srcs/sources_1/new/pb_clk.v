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
    input Clk_1Hz,
    input Inp_0,
    input Inp_1,
    output reg Clk_pb
);

wire Inp_pulse;
assign Inp_pulse = Inp_0 | Inp_1;

always @(posedge Clk_1Hz)
    Clk_pb <= Inp_pulse;

endmodule

