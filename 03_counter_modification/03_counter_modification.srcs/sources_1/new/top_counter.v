`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/03/2026 08:19:02 PM
// Design Name: 
// Module Name: top_counter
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
    wire tick;
    clk_div_rtl c(.clk_100M(clk_100M), .rst(rst), .tick(tick));
    custom_counter ctr(.clk(clk_100M), .UP(UP), .rst(rst), .tick(tick), .count(count));
endmodule

module custom_counter(input clk, input rst, input UP, input tick, output reg [4:0] count);
    reg [2:0] ps, ns;
    always @(posedge clk) begin
        if (rst) begin
            if (UP) ps <= 0;
            else ps <= 4;
        end
        else if (tick) ps <= ns;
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


module clk_div_rtl(input clk_100M, input rst, output reg tick=0);
    reg [26:0] count=0;
    always @(posedge clk_100M) begin
//        if (rst) begin
//            count <= 0;
//            tick  <= 0;
//        end else
        if (count == 99999999) begin
            count <= 0;
            tick  <= 1;
        end
        else begin
            count <= count + 1;
            tick  <= 0;
        end
    end
endmodule


