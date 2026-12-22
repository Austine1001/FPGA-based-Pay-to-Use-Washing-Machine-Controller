`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/22/2026 05:07:44 AM
// Design Name: 
// Module Name: washing_machine_fsm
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


module washing_machine_fsm(
input wire clk,
input wire reset,
input wire X,   //input 1 bit
input wire move_idle,
output reg [2:0] state

    );
    localparam IDLE = 3'b000;
    localparam WASH = 3'b001;
    localparam RINSE = 3'b010;
    localparam SPIN = 3'b011;
    localparam DONE = 3'b100;
    
    reg[2:0] next_state;
    
    always @(posedge clk or posedge reset) begin
    
    if (reset || move_idle) begin
    state <= IDLE;
    end
    else begin
    state <= next_state;
    end
    
    end
    
    always @(*) begin
    
    case (state)
    IDLE: next_state = (X) ? WASH:IDLE;
    WASH: next_state = (X) ? RINSE:WASH;
    RINSE: next_state = (X) ? SPIN:RINSE;
    SPIN: next_state = (X) ? DONE:SPIN;
    DONE: next_state = (X) ? IDLE:DONE;
    default: next_state = IDLE;
    endcase
    
    end

endmodule
