`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/22/2026 02:43:30 PM
// Design Name: 
// Module Name: payment_fsm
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


module payment_fsm(
input wire clk,
input wire reset,
input wire [1:0] X, //2 bit input
input wire move_zero,
output reg [2:0] state
    );
    
    localparam ZERO = 3'b000;
    localparam ONE = 3'b001;
    localparam TWO = 3'b010;
    localparam THREE = 3'b011;
    localparam FOUR = 3'b100;
    localparam FIVE = 3'b101;
   
    
    //physical input logic for board
    reg [1:0] X_prev;
    wire [1:0] X_pulse;

    always @(posedge clk) begin
        X_prev <= X; //save previous state of the switches
    end

    //pulse is high only when switch goes from 0 to 1)
    assign X_pulse[0] = (X[0] == 1'b1 && X_prev[0] == 1'b0);
    assign X_pulse[1] = (X[1] == 1'b1 && X_prev[1] == 1'b0);
    
    reg [2:0] next_state;
    always @(posedge clk or posedge reset) begin
 
    if (reset || move_zero) begin
    state <= ZERO;
    end
    
    else begin
    state <= next_state;
    end
    
    end
    
    //next state logic
    always @(*) begin
    
    case (state)
    
    ZERO: begin
    if (X == 2'b00) next_state = ZERO;
    else if (X_pulse == 2'b01) next_state = ONE;
    else if (X_pulse == 2'b10) next_state = TWO;
    else  next_state = ZERO;
    end
    
    ONE: begin
    if (X_pulse == 2'b00) next_state = ONE;
    else if (X_pulse == 2'b01) next_state = TWO;
    else if (X_pulse == 2'b10) next_state = THREE;
    else  next_state = ONE;
    end
    
    TWO: begin
    if (X_pulse == 2'b00) next_state = TWO;
    else if (X_pulse == 2'b01) next_state = THREE;
    else if (X_pulse == 2'b10) next_state = FOUR;
    else  next_state = TWO;
    end
    
    THREE: begin
    if (X_pulse == 2'b00) next_state = THREE;
    else if (X_pulse == 2'b01) next_state = FOUR;
    else if (X_pulse == 2'b10) next_state = FIVE;
    else  next_state = THREE;
    end
    
    FOUR: begin
    if (X_pulse == 2'b00) next_state = FOUR;
    else if (X_pulse == 2'b01) next_state = FIVE;
    else if (X_pulse == 2'b10) next_state = FIVE;
    else  next_state = FOUR;
    end
    
    FIVE: begin
    if (X_pulse == 2'b00 || X_pulse == 2'b01||X_pulse == 2'b10 ) next_state = FIVE;
    else  next_state = FIVE;
    end
    
    
    endcase
    
   
    end
    
    
    
    
endmodule
