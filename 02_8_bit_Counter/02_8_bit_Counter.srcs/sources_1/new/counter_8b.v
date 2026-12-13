`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/25/2026 08:51:37 AM
// Design Name: 
// Module Name: counter_8b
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


module counter_8b(input clk, input rst, output reg [7:0] count);
    reg [7:0] present_state=0, new_state;
    always @(posedge clk) begin
        if(rst)present_state<=0;
        else present_state<=new_state;
    end
    always @(*) begin
	    new_state<=present_state+1; //inefficient hardware
    end
    always @(*)
	   count<=present_state;
endmodule

