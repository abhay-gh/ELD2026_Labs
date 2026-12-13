`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/25/2026 05:05:06 PM
// Design Name: 
// Module Name: custom_counter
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


module custom_counter(input clk, input rst, input UP, output reg [4:0] count);
	reg [2:0] ps,ns;
	always @(posedge clk or posedge rst) begin
		if(rst) begin
			if(UP)ps<=0;
			else ps<=4;
		end
		else ps<=ns;
	end
	always @(*) begin
		if(UP) begin
			if(ps==4)ns=0;
			else ns=ps+1;
		end
		else begin
			if(ps==0)ns=4;
			else ns=ps-1;
		end
	end
	always @(*) begin
		count=ps*5;  //* is an operator, synthessis decides actual implementation
	end
endmodule
