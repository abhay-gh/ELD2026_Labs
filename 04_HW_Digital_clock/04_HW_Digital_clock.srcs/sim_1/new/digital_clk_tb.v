`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/16/2026 04:27:56 PM
// Design Name: 
// Module Name: digital_clk_tb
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


module dig_clk_tb();

    reg clk;
    reg rst;
    wire [5:0] sec;
    wire [5:0] min;
    
    dig_clk uut (
        .clk(clk), 
        .rst(rst), 
        .sec(sec), 
        .min(min)
    );
    
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        
        #15;
        rst = 0;
        
        #45000;
        
        $finish;
    end

endmodule