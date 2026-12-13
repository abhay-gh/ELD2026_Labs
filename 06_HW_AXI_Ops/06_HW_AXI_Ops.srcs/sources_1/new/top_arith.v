`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2026 10:49:30 PM
// Design Name: 
// Module Name: top_arith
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


module top_arith(input clk,input [31:0] x,input x_valid,output x_ready,input [31:0] y,input y_valid,output y_ready,output [31:0] z,output z_valid,input z_ready);

    wire [31:0] sqrt_data,log_data,recpr_data,add1_data;
    wire sqrt_valid,sqrt_ready,log_valid,log_ready,recpr_valid,recpr_ready,add1_valid,add1_ready;
    localparam [31:0] CONST_1_5 = 32'b00111111110000000000000000000000;

    sqrt_ip u_sqrt(
        .aclk(clk),
        .s_axis_a_tvalid(x_valid),
        .s_axis_a_tready(x_ready),
        .s_axis_a_tdata(x),
        .m_axis_result_tvalid(sqrt_valid),
        .m_axis_result_tready(sqrt_ready),
        .m_axis_result_tdata(sqrt_data)
    );

    log_ip u_log(
        .aclk(clk),
        .s_axis_a_tvalid(y_valid),
        .s_axis_a_tready(y_ready),
        .s_axis_a_tdata(y),
        .m_axis_result_tvalid(log_valid),
        .m_axis_result_tready(log_ready),
        .m_axis_result_tdata(log_data)
    );

    recpr_ip u_recpr(
        .aclk(clk),
        .s_axis_a_tvalid(log_valid),
        .s_axis_a_tready(log_ready),
        .s_axis_a_tdata(log_data),
        .m_axis_result_tvalid(recpr_valid),
        .m_axis_result_tready(recpr_ready),
        .m_axis_result_tdata(recpr_data)
    );

    add_ip u_add1(
        .aclk(clk),
        .s_axis_a_tvalid(sqrt_valid),
        .s_axis_a_tready(sqrt_ready),
        .s_axis_a_tdata(sqrt_data),
        .s_axis_b_tvalid(recpr_valid),
        .s_axis_b_tready(recpr_ready),
        .s_axis_b_tdata(recpr_data),
        .s_axis_operation_tvalid(1'b1),
        .s_axis_operation_tready(),
        .s_axis_operation_tdata(8'h00),
        .m_axis_result_tvalid(add1_valid),
        .m_axis_result_tready(add1_ready),
        .m_axis_result_tdata(add1_data)
    );

    add_ip u_add2(
        .aclk(clk),
        .s_axis_a_tvalid(add1_valid),
        .s_axis_a_tready(add1_ready),
        .s_axis_a_tdata(add1_data),
        .s_axis_b_tvalid(add1_valid),
        .s_axis_b_tready(),
        .s_axis_b_tdata(CONST_1_5),
        .s_axis_operation_tvalid(1'b1),
        .s_axis_operation_tready(),
        .s_axis_operation_tdata(8'h00),
        .m_axis_result_tvalid(z_valid),
        .m_axis_result_tready(z_ready),
        .m_axis_result_tdata(z)
    );

endmodule
