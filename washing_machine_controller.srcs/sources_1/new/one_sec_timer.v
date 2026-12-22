`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/22/2026 04:29:47 AM
// Design Name: 
// Module Name: one_sec_timer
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


module one_sec_timer(
input wire clk,   //works at 100MHz
input wire reset,
input wire fast_switch,      
output reg tick
    );
    
    reg [26:0] counter;   //to store up to 100M
    wire [26:0] limit;
    
    assign limit = (fast_switch) ? 27'd9_999_999:27'd99_999_999;
    
    always @(posedge clk or posedge reset) begin
    
    if (reset) begin
    counter <= 0;
    tick <= 0; 
    end
    
    else begin
    if (counter >= limit) begin
    counter <= 0; //starting counting again
    tick <= 1;   // 1 "second"
    end
    else begin
    counter <= counter +1;   //keep counting
    tick <= 0;  //not a full second
    end
    end
    
    end
    
endmodule
