`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 07:01:32 PM
// Design Name: 
// Module Name: fft_mul_tb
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


module fft_mul_tb;

    reg aclk = 0;
    reg aresetn = 0;

    reg [7:0] s_axis_config_tdata;
    reg s_axis_config_tvalid;
    wire s_axis_config_tready;

    reg [63:0] s_axis_data_tdata;
    reg s_axis_data_tvalid, s_axis_data_tlast, mul_result_tlast;
    wire s_axis_data_tready;

    wire [63:0] m_axis_data_tdata;
    wire m_axis_data_tvalid, m_axis_data_tlast;
    wire m_axis_data_tready;

    wire [31:0] wc_data;
    wire wc_valid, wc_ready;

    wire [31:0] mul_result_data;
    wire mul_result_valid;
    reg mul_result_ready;

    reg [31:0] input_data_r [0:7];
    reg [31:0] input_data_im [0:7];

    reg [31:0] output_data_r [0:7];
    reg [31:0] output_data_im [0:7];

    integer i, j;

    always #5 aclk = ~aclk;

    xfft_8 fft_inst (
        .aclk(aclk),
        .s_axis_config_tdata(s_axis_config_tdata),
        .s_axis_config_tvalid(s_axis_config_tvalid),
        .s_axis_config_tready(s_axis_config_tready),
        .s_axis_data_tdata(s_axis_data_tdata),
        .s_axis_data_tvalid(s_axis_data_tvalid),
        .s_axis_data_tready(s_axis_data_tready),
        .s_axis_data_tlast(s_axis_data_tlast),
        .m_axis_data_tdata(m_axis_data_tdata),
        .m_axis_data_tvalid(m_axis_data_tvalid),
        .m_axis_data_tready(m_axis_data_tready),
        .m_axis_data_tlast(m_axis_data_tlast),
        .event_frame_started(),
        .event_tlast_unexpected(),
        .event_tlast_missing(),
        .event_status_channel_halt(),
        .event_data_in_channel_halt(),
        .event_data_out_channel_halt()
    );

    axis_dwidth_converter_64_to_32 width_inst (
        .aclk(aclk),
        .aresetn(aresetn),
        .s_axis_tvalid(m_axis_data_tvalid),
        .s_axis_tready(m_axis_data_tready),
        .s_axis_tdata(m_axis_data_tdata),
        .s_axis_tlast(m_axis_data_tlast),
        .m_axis_tvalid(wc_valid),
        .m_axis_tready(wc_ready),
        .m_axis_tdata(wc_data),
        .m_axis_tlast()
    );

    mul mul_inst (
        .aclk(aclk),
        .s_axis_a_tvalid(wc_valid),
        .s_axis_a_tready(wc_ready),
        .s_axis_a_tdata(wc_data),
        .s_axis_b_tvalid(1'b1),
        .s_axis_b_tready(),
        .s_axis_b_tdata(32'h3FC00000),
        .m_axis_result_tvalid(mul_result_valid),
        .m_axis_result_tready(mul_result_ready),
        .m_axis_result_tdata(mul_result_data)
    );

    initial begin
        s_axis_config_tdata = 0;
        s_axis_config_tvalid = 0;

        s_axis_data_tdata = 0;
        s_axis_data_tvalid = 0;
        s_axis_data_tlast = 0;
        mul_result_tlast = 0;

        mul_result_ready = 0;

        for (i = 0; i < 8; i = i + 1) begin
            input_data_r[i] = 32'h00000000;
            input_data_im[i] = 32'h00000000;

            output_data_r[i] = 32'hxxxxxxxx;
            output_data_im[i] = 32'hxxxxxxxx;
        end

        input_data_r[7] = 32'h3F800000;

        repeat (10) @(posedge aclk);
        #1 aresetn = 1;

        @(posedge aclk);
        #1;
        s_axis_config_tdata = 8'h01;
        s_axis_config_tvalid = 1;

        @(posedge aclk);
        while (s_axis_config_tready == 0)
            @(posedge aclk);

        #1 s_axis_config_tvalid = 0;

        for (i = 0; i < 8; i = i + 1) begin
            @(posedge aclk);
            #1;

            s_axis_data_tdata = {
                input_data_im[i], input_data_r[i]
            };
            s_axis_data_tvalid = 1;
            s_axis_data_tlast = (i == 7);

            @(posedge aclk);
            while (s_axis_data_tready == 0)
                @(posedge aclk);

            #1;
            s_axis_data_tvalid = 0;
            s_axis_data_tlast = 0;
        end
    end

    initial begin
        wait (aresetn == 1);

        for (j = 0; j < 8; j = j + 1) begin
            mul_result_ready = 1;
            mul_result_tlast = (i == 7);
            wait (mul_result_valid == 1);

            #2 output_data_r[j] = mul_result_data;

            #8 mul_result_ready = 0;
            mul_result_ready = 1;
            wait (mul_result_valid == 1);

            #2 output_data_im[j] = mul_result_data;

            #8 mul_result_ready = 0;
        end

        #20 $stop;
    end

endmodule