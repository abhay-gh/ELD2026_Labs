`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/05/2026 04:40:12 PM
// Design Name: 
// Module Name: 50dc_way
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


module vio_wrapper(input clk_100M);
    wire rst, UP;
    wire [4:0] count;
    vio_0 viow (.clk(clk_100M), .probe_in0(count), .probe_out0(rst), .probe_out1(UP));
    top_counter viotc(.clk_100M(clk_100M), .rst(rst), .UP(UP), .count(count));
endmodule

module top_counter(input clk_100M, input rst, input UP, output [4:0] count);
    wire clk_1Hz;
    clk_div_50 cd (.clk_100M(clk_100M), .clk_1Hz_out(clk_1Hz));
    custom_counter ctr (.clk_1Hz(clk_1Hz), .UP(UP), .rst(rst), .count(count));
endmodule

module clk_div_50(input clk_100M, output reg clk_1Hz_out=0);
    reg [25:0] count = 0;
//    reg clk_reg = 0;
    
    always @(posedge clk_100M) begin
        if (count == 49_999_999) begin
            count <= 0;
            clk_1Hz_out <= ~clk_1Hz_out; // Toggles every 0.5 seconds
        end else begin
            count <= count + 1;
        end
    end
    
    // Elevates the logic signal to the FPGA's dedicated clock network
//    BUFG bufg_inst (.I(clk_reg), .O(clk_1Hz_out));
endmodule

module custom_counter(input clk_1Hz, input rst, input UP, output reg [4:0] count);
    reg [2:0] ps, ns;
    
    always @(posedge clk_1Hz) begin
        if (rst) begin
            if (UP) ps <= 0;
            else ps <= 4;
        end
        else ps <= ns;
    end
    
    always @(*) begin
        if (UP) begin
            if (ps >= 4) ns = 0;
            else ns = ps + 1;
        end
        else begin
            if (ps == 0 || ps > 4) ns = 4;
            else ns = ps - 1;
        end
    end
    
    always @(*) begin
        count = ps * 5;
    end
endmodule
