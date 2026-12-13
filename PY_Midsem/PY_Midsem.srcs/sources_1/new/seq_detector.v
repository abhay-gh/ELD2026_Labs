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


module seq_det_000111000(
    input Clk_pb,
    input rst,
    input din0,
    input din1,
    output reg detect,
    output [3:0] FSM_state
);

parameter S0 = 4'd0, S1 = 4'd1, S2 = 4'd2, S3 = 4'd3, S4 = 4'd4, 
          S5 = 4'd5, S6 = 4'd6, S7 = 4'd7, S8 = 4'd8, S9 = 4'd9;
          
reg [3:0] present_state = S0;
reg [3:0] next_state;

// Output the state to VIO
assign FSM_state = present_state; 

// FSM runs on the Push-Button Clock, just like your template
always @(posedge Clk_pb or posedge rst)
begin
    if (rst)
        present_state <= S0;
    else
        present_state <= next_state;
end

always @(*)
begin
    case (present_state)
        // If din0 is pressed, we evaluate it as a '0'. 
        // Otherwise, we assume din1 was pressed and evaluate it as a '1'.
        S0: if(din0 == 1) next_state = S1; else next_state = S0;
        S1: if(din0 == 1) next_state = S2; else next_state = S0;
        S2: if(din0 == 1) next_state = S3; else next_state = S0;
        
        // At S3 we have '000'. Another '0' keeps us at '000' (S3). A '1' moves us to S4.
        S3: if(din0 == 1) next_state = S3; else next_state = S4;
        
        S4: if(din0 == 1) next_state = S1; else next_state = S5;
        S5: if(din0 == 1) next_state = S1; else next_state = S6;
        S6: if(din0 == 1) next_state = S7; else next_state = S0;
        S7: if(din0 == 1) next_state = S8; else next_state = S0;
        S8: if(din0 == 1) next_state = S9; else next_state = S0;
        
        // Overlapping states from S9 (000111000)
        S9: if(din0 == 1) next_state = S3; else next_state = S4; 
        
        default: next_state = S0;
    endcase
end

always @(*)
begin
    if(present_state == S9) begin
        detect = 1;
    end
    else begin
        detect = 0;
    end
end

endmodule