`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/15/2026 09:42:12 AM
// Design Name: 
// Module Name: seq_detector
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


module seq_gen_2_50(
    input clk,
    input rst,
    input pause,
    output reg [5:0] seq_out,
    output [2:0] FSM_state
);

// 8 states for the 8 sequence numbers
parameter S0 = 3'd0, S1 = 3'd1, S2 = 3'd2, S3 = 3'd3, 
          S4 = 3'd4, S5 = 3'd5, S6 = 3'd6, S7 = 3'd7;

reg [2:0] present_state = S0;
reg [2:0] next_state;

assign FSM_state = present_state;

// Block 1: Sequential state updates
always @(posedge clk or posedge rst)
begin
    if (rst)
        present_state <= S0;
    else
        present_state <= next_state;
end

// Block 2: Combinational Next State Logic (with PAUSE handling)
always @(*)
begin
    if (pause) begin
        next_state = present_state; // Hold current state when PAUSE is high
    end
    else begin
        case (present_state)
            S0: next_state = S1; // 2  -> 20
            S1: next_state = S2; // 20 -> 3
            S2: next_state = S3; // 3  -> 30
            S3: next_state = S4; // 30 -> 4
            S4: next_state = S5; // 4  -> 40
            S5: next_state = S6; // 40 -> 5
            S6: next_state = S7; // 5  -> 50
            S7: next_state = S0; // 50 -> 2
            default: next_state = S0;
        endcase
    end
end

// Block 3: Combinational Output Assignment
always @(*)
begin
    case (present_state)
        S0: seq_out = 6'd2;
        S1: seq_out = 6'd20;
        S2: seq_out = 6'd3;
        S3: seq_out = 6'd30;
        S4: seq_out = 6'd4;
        S5: seq_out = 6'd40;
        S6: seq_out = 6'd5;
        S7: seq_out = 6'd50;
        default: seq_out = 6'd2;
    endcase
end

endmodule