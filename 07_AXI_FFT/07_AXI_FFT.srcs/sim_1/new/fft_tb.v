`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/10/2026 09:59:12 AM
// Design Name: 
// Module Name: fft_tb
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


module FFT_TB();

// Signal Declarations
reg clock;
reg resetn;

// Config Channel
reg [7:0] c_data;
reg c_valid;
wire c_ready;

// Data Input Channel
reg [63:0] ffti_data;
reg ffti_valid;
reg ffti_last;
wire ffti_ready;

// Data Output Channel
wire [63:0] ffto_data;
wire ffto_valid;
wire ffto_last;
reg ffto_ready;

// Data Arrays
reg [31:0] input_data_r [7:0];
reg [31:0] input_data_im [7:0];
reg [31:0] output_data_r [7:0];
reg [31:0] output_data_im [7:0];

// Loop variables
integer i;
integer out_idx = 0;

// FFT IP Instantiation
xfft_8 fft1 (
  .aclk(clock),                                               // input wire aclk
  .aresetn(resetn),                                           // input wire aresetn
  .s_axis_config_tdata(c_data),                               // input wire [7 : 0] s_axis_config_tdata
  .s_axis_config_tvalid(c_valid),                             // input wire s_axis_config_tvalid
  .s_axis_config_tready(c_ready),                             // output wire s_axis_config_tready
  .s_axis_data_tdata(ffti_data),                              // input wire [63 : 0] s_axis_data_tdata
  .s_axis_data_tvalid(ffti_valid),                            // input wire s_axis_data_tvalid
  .s_axis_data_tready(ffti_ready),                            // output wire s_axis_data_tready
  .s_axis_data_tlast(ffti_last),                              // input wire s_axis_data_tlast
  .m_axis_data_tdata(ffto_data),                              // output wire [63 : 0] m_axis_data_tdata
  .m_axis_data_tvalid(ffto_valid),                            // output wire m_axis_data_tvalid
  .m_axis_data_tready(ffto_ready),                            // input wire m_axis_data_tready
  .m_axis_data_tlast(ffto_last),                              // output wire m_axis_data_tlast
  .event_frame_started(),                                     // output wire event_frame_started
  .event_tlast_unexpected(),                                  // output wire event_tlast_unexpected
  .event_tlast_missing(),                                     // output wire event_tlast_missing
  .event_status_channel_halt(),                               // output wire event_status_channel_halt
  .event_data_in_channel_halt(),                              // output wire event_data_in_channel_halt
  .event_data_out_channel_halt()                              // output wire event_data_out_channel_halt
);

// Clock Generation (10ns period)
initial clock = 0;
always #5 clock = ~clock; 

// Prepare input data
initial begin
    // Complex input data to be passed to FFT
    input_data_r[0] = 32'h0;
    input_data_im[0] = 32'h0;
    input_data_r[1] = 32'h0;
    input_data_im[1] = 32'h0;
    input_data_r[2] = 32'h0;
    input_data_im[2] = 32'h0;
    input_data_r[3] = 32'h0;
    input_data_im[3] = 32'h0;
    input_data_r[4] = 32'h0;
    input_data_im[4] = 32'h0;
    input_data_r[5] = 32'h0;
    input_data_im[5] = 32'h0;
    input_data_r[6] = 32'h0;
    input_data_im[6] = 32'h0;
    input_data_r[7] = 32'h3f800000; // 1.0 at index 7 to match MATLAB example
    input_data_im[7] = 32'h0;
end

// Main Stimulus Block (Synchronous AXI-Stream Handshaking)
initial begin 
    // 1. Initialize Default Values
    resetn = 0;
    c_valid = 0;
    c_data = 0;
    ffti_valid = 0;
    ffti_data = 0;
    ffti_last = 0;
    ffto_ready = 1; // Always ready to receive
    
    // 2. Reset Sequence
    repeat(10) @(posedge clock);
    resetn <= 1;
    repeat(5) @(posedge clock);

    // 3. Send Configuration (Forward FFT)
    c_valid <= 1;
    c_data  <= 8'd1; 
    @(posedge clock);
    while (c_ready == 0) @(posedge clock);
    c_valid <= 0;

    repeat(5) @(posedge clock);

    // 4. Send Input Data (Sequential order 0 to 7)
    for(i = 0; i < 8; i = i + 1) begin
        ffti_valid <= 1;
        ffti_data  <= {input_data_im[i], input_data_r[i]};
        ffti_last  <= (i == 7) ? 1'b1 : 1'b0; // Assert TLAST on the 8th sample
        
        @(posedge clock);
        while (ffti_ready == 0) @(posedge clock);
    end
    
    // Clear data channel signals after successful transfer
    ffti_valid <= 0;
    ffti_last  <= 0;
    ffti_data  <= 64'd0;
end

// Output Capture Block (Triggers automatically when IP produces data)
always @(posedge clock) begin
    if (resetn == 1 && ffto_valid == 1 && ffto_ready == 1) begin
        {output_data_im[out_idx], output_data_r[out_idx]} = ffto_data;
        out_idx = out_idx + 1;
        
        // Stop simulation when all 8 samples are received
        if (out_idx == 8) begin
            $display("FFT Frame Captured Successfully!");
            #100 $stop;
        end
    end
end

endmodule