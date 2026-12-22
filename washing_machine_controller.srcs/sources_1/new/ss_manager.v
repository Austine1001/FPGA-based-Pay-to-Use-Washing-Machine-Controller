`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/22/2026 06:56:03 AM
// Design Name: 
// Module Name: ss_manager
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


module ss_manager(
input wire clk,
input wire ss_button,
input wire [2:0] state,
input wire tick,   //connected to timer for 1 second pulse
output reg pause,
output wire sys_reset,
output reg led

    );
    localparam IDLE = 3'b000;
    localparam WASH = 3'b001;
    localparam RINSE = 3'b010;
    localparam SPIN = 3'b011;
    localparam DONE = 3'b100;
    
    
    reg ss_prev;
    wire ss_pulse;
    
    //making sure button toggles once
    always @(posedge clk) begin
    ss_prev <= ss_button;
    end
    assign ss_pulse = (ss_button==1)&& (ss_prev == 0);
    assign sys_reset = ((state == IDLE || state == DONE) && ss_pulse);
    
    //state detection
    wire is_active = (state == WASH || state == RINSE || state == SPIN); //wash rinse spin -- change if wrong state code
   
    //pause logic
    always @(posedge clk) begin
        if (sys_reset) begin
            pause <= 0;
        end else if (is_active && ss_pulse) begin
            pause <= ~pause;
        end else if (state == IDLE || state == DONE) begin
            pause <= 0;
        end
    end
    
    //LED blinker to indicate end of cycle
    always @(posedge clk) begin   
    if (state != DONE) begin
    led <= 0;
    end
    else if (tick) begin
    led <= ~led; //on and off
    end
    
    end
  
   
endmodule
