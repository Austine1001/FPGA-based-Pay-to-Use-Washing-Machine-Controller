`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/24/2026 04:26:33 AM
// Design Name: 
// Module Name: payment_fsm_tb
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



module payment_fsm_tb();
reg clk;
reg reset;
reg [1:0] X;
reg move_zero;
wire [2:0] state;

payment_fsm uut (.clk(clk),.reset(reset),.X(X),.move_zero(move_zero),.state(state));

always #5 clk = ~clk;

task drop_coin;
input [1:0] coin_type;
begin
@(posedge clk); // Align to the clock edge first
#1;
X = coin_type;
repeat(3) @(posedge clk);

#1
X = 2'b00;
repeat(5) @(posedge clk);
end
endtask

initial begin
clk = 0;
reset = 0;
#1
X = 2'b00;
move_zero = 0;


$monitor("Time=%0t | State=%b | Input X=%b", $time, state, X);
#10 reset = 1;
#10 reset = 0;
#20;

$display("Adding 1 Cedi");
drop_coin(2'b01);

$display("Adding 2 Cedis");
drop_coin(2'b10);

$display("Adding 2 Cedis");
drop_coin(2'b10);
#50;

$display("Testing move_zero back to ZERO");
move_zero = 1;
#10 move_zero = 0;
#30;

$display("Testing over-payment system");
drop_coin(2'b10);
drop_coin(2'b10);
drop_coin(2'b10);
#100;

$display("Simulation Complete");
$finish;
end
endmodule