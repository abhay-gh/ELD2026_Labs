`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/16/2026 02:45:07 PM
// Design Name: 
// Module Name: digital_clock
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


module dig_clk(input clk, input rst, output reg [5:0] sec, output reg [5:0] min);
	reg [5:0] ps_sec=0;
	reg [5:0] ps_min=0;
	reg [5:0] ns_sec, ns_min;
	always @(posedge clk or posedge rst)begin
		if(rst)begin
			ps_sec<=0;
			ps_min<=0;
		end
		else begin
			ps_sec<=ns_sec;
			ps_min<=ns_min;
		end
	end
	always @(*)begin
		ns_sec=ps_sec+1;
		ns_min=ps_min;
		if(ps_sec==59)begin
			ns_sec=0;
			if(ps_min==59)ns_min=0;
			else ns_min=ps_min+1;
		end
	end
	always @(*)begin
		sec=ps_sec;
		min=ps_min;
	end
endmodule

