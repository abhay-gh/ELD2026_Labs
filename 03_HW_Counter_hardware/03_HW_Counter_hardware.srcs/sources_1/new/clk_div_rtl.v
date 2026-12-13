`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/03/2026 08:09:07 PM
// Design Name: 
// Module Name: clk_div_rtl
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


module clk_div_rtl(input clk_8M, output clk);
	reg [22:0] ps=0;
	reg [22:0] ns;  //donot initialize to 0 here
	always @(posedge clk_8M)
		ps<=ns;
	always @(*)
		ns=ps+1;
	assign clk=ps[22];
    
endmodule

