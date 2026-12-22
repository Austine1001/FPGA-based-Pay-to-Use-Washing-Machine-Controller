`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/22/2026 03:50:12 AM
// Design Name: 
// Module Name: cycle_counter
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


module cycle_counter #(parameter max_time = 30)
(
input wire clk,
input wire reset,
input wire enable,
output reg[5:0] count,   //6 bits to hold max time 55 and below
output wire count_done   //high when counter is done

    );
    
    always @(posedge clk or posedge reset) begin
    
    if (reset) begin
    count <= 0;
    end
    else if (enable && count< max_time) begin   //stop when counter gets to 0
    count <= count+1;
    end
    
    end
    
    assign count_done = (count >= max_time);   //when timer reaches 0
    
endmodule
