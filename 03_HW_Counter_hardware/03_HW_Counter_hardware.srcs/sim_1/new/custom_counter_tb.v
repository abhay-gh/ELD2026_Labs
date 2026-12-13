`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/25/2026 05:26:07 PM
// Design Name: 
// Module Name: custom_counter_tb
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


module custom_counter_tb();
    reg clk;
    reg rst;
    reg UP;
    wire [4:0] count;
    custom_counter c1(.clk(clk),.rst(rst),.UP(UP),.count(count));
    
    always
        #5 clk=~clk;
        
    initial begin
        clk = 1;
        rst = 1;
        UP = 1;

        #20 rst = 0;
        
        #100 UP = 0;
        #100 rst = 1;
        #100  $stop;
    end
endmodule