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
    input [9:0] Inp,
    output reg Clk_pb
);

wire Inp_pulse;
// Pulse triggers if any button 0-9 is pressed
assign Inp_pulse = Inp[0] | Inp[1] | Inp[2] | Inp[3] | Inp[4] | 
                   Inp[5] | Inp[6] | Inp[7] | Inp[8] | Inp[9];

always @(posedge Clk_1Hz)
    Clk_pb <= Inp_pulse;

endmodule

