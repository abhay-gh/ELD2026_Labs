`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/25/2026 09:03:04 AM
// Design Name: 
// Module Name: counter_8b_tb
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


module counter_8b_tb();
    reg clk=0;
    reg rst=1;
    wire [7:0] count;
    counter_8b c1(.clk(clk),.rst(rst),.count(count));
    
    always
        #5 clk<=~clk;
        
    initial begin
        rst=1;
        #50 rst=0;
//        #100 rst=1;
//        #200 rst=0;
        #3000 $stop;
    end
endmodule