`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/22/2026 03:35:38 AM
// Design Name: 
// Module Name: bin2_7seg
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


module bin2_7seg(
    input wire [3:0] bin_num,
    output wire a,b,c,d,e,f,g
    );
    reg [6:0] segments; //for7bit pattern
    
    assign {a,b,c,d,e,f,g} = segments;
    
    always @(*)begin
    case(bin_num)
    4'h0: segments = 7'b1111110;
    4'h1: segments = 7'b0110000;
    4'h2: segments = 7'b1101101;
    4'h3: segments = 7'b1111001;
    4'h4: segments = 7'b0110011;
    4'h5: segments = 7'b1011011;
    4'h6: segments = 7'b1011111;
    4'h7: segments = 7'b1110000;
    4'h8: segments = 7'b1111111;
    4'h9: segments = 7'b1111011;
    default: segments = 7'b0000000;
    endcase
    
    end
    
    
endmodule
