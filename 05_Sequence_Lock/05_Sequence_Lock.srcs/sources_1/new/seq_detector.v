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


module FSM_moore_3527(
    input Clk_pb,
    input Clear,
    input [9:0] Inp,
    output reg Allowed,
    output reg Denied,
    output [2:0] FSM_state
);

parameter S0 = 3'b000, S1 = 3'b001, S2 = 3'b010, S3 = 3'b011, S4 = 3'b100, S5 = 3'b101;
reg [2:0] present_state = S0;
reg [2:0] next_state;

always @(posedge Clk_pb or posedge Clear)
begin
    if (Clear)
        present_state <= S0;
    else
        present_state <= next_state;
end

always @(*)
begin
    case (present_state)
        S0: if(Inp[3] == 1)
                next_state = S1;
            else
                next_state = S0;

        S1: if(Inp[5] == 1)
                next_state = S2;
            else
                next_state = S0;

        S2: if(Inp[2] == 1)
                next_state = S3;
            else
                next_state = S2;

        S3: if(Inp[7] == 1)
                next_state = S4;
            else
                next_state = S5;

        S4: if(Inp[3] == 1)
                next_state = S1;
            else
                next_state = S0;
        
        S5: if(Inp[3] == 1)
                 next_state = S1;
            else
                 next_state = S0;
        
        default: next_state = S0;
    endcase
end

always @(*)
begin
    if(present_state == S4) begin
        Allowed = 1;
        Denied = 0;
     end
    else if(present_state == S5) begin
                Allowed = 0;
                Denied = 1;
    end
    else begin
        Allowed = 0;
        Denied = 0;
    end
end

assign FSM_state = present_state;

endmodule

