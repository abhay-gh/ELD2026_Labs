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


module digital_lock_fsm(
    input Clk_pb,
    input rst,
    input [9:0] Inp,
    output reg Allowed,
    output [3:0] FSM_state
);

// 9 States (No Error States - Immediate Reset/Jump)
parameter IDLE = 4'd0, 
          S1 = 4'd1, S2 = 4'd2, S3 = 4'd3, S4 = 4'd4, // Path 1: 1-2-1-0
          S5 = 4'd5, S6 = 4'd6, S7 = 4'd7, S8 = 4'd8; // Path 2: 6-8-9-4

reg [3:0] present_state = IDLE;
reg [3:0] next_state;

// Output the present state for debugging on VIO
assign FSM_state = present_state;

// Block 1: Sequential State Update
always @(posedge Clk_pb or posedge rst)
begin
    if (rst)
        present_state <= IDLE;
    else
        present_state <= next_state;
end

// Block 2: Combinational Next State Logic (Sequence Detector Style)
always @(*)
begin
    case (present_state)
        // From any unlocked or idle state, look for a '1' or a '6'
        IDLE, S4, S8: begin
            if (Inp[1] == 1)      next_state = S1; 
            else if (Inp[6] == 1) next_state = S5; 
            else                  next_state = IDLE; 
        end

        // --- PATH 1 (1-2-1-0) ---
        S1: begin
            if (Inp[2] == 1)      next_state = S2; 
            else if (Inp[1] == 1) next_state = S1; // Pressed '1' again, restart Seq 1
            else if (Inp[6] == 1) next_state = S5; // Pressed '6', jump to start of Seq 2
            else                  next_state = IDLE;
        end
        S2: begin
            if (Inp[1] == 1)      next_state = S3; 
            else if (Inp[6] == 1) next_state = S5; // Pressed '6', jump to start of Seq 2
            else                  next_state = IDLE;
        end
        S3: begin
            if (Inp[0] == 1)      next_state = S4; // UNLOCK!
            else if (Inp[1] == 1) next_state = S1; // '1-2-1-1' -> the last '1' starts new sequence
            else if (Inp[6] == 1) next_state = S5; // Jump to start of Seq 2
            else                  next_state = IDLE;
        end

        // --- PATH 2 (6-8-9-4) ---
        S5: begin
            if (Inp[8] == 1)      next_state = S6;
            else if (Inp[6] == 1) next_state = S5; // Pressed '6' again, restart Seq 2
            else if (Inp[1] == 1) next_state = S1; // Pressed '1', jump to start of Seq 1
            else                  next_state = IDLE;
        end
        S6: begin
            if (Inp[9] == 1)      next_state = S7;
            else if (Inp[6] == 1) next_state = S5; // Pressed '6', jump to start of Seq 2
            else if (Inp[1] == 1) next_state = S1; // Pressed '1', jump to start of Seq 1
            else                  next_state = IDLE;
        end
        S7: begin
            if (Inp[4] == 1)      next_state = S8; // UNLOCK!
            else if (Inp[6] == 1) next_state = S5; // Jump to start of Seq 2
            else if (Inp[1] == 1) next_state = S1; // Jump to start of Seq 1
            else                  next_state = IDLE;
        end
        
        default: next_state = IDLE;
    endcase
end

// Block 3: Combinational Output Logic
always @(*)
begin
    if (present_state == S4 || present_state == S8) begin
        Allowed = 1;
    end
    else begin
        Allowed = 0;
    end
end

endmodule