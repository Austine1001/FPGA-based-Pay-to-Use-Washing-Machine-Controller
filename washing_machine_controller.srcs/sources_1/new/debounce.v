`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/23/2026 11:36:43 PM
// Design Name: 
// Module Name: debounce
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


module debouncer(
    input wire clk,
    input wire noisy_in,
    output reg clean_out
);
    reg [19:0] count = 0;
    reg sync_0, sync_1;

    always @(posedge clk) begin
        sync_0 <= noisy_in;
        sync_1 <= sync_0;

        if (sync_1 != clean_out) begin
            count <= count + 1;
            if (count == 20'hFFFFF) begin
                clean_out <= sync_1;
                count <= 0;
            end
        end else begin
            count <= 0;
        end
    end
endmodule
