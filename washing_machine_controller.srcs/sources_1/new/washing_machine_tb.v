`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/24/2026 03:49:15 AM
// Design Name: 
// Module Name: washing_machine_tb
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


module washing_machine_tb();

//declaring signals
reg clk;
reg reset_in;
reg X;

wire[2:0] state;

washing_machine_fsm uut(.clk(clk),.reset(reset_in),.X(X),.state(state));

//clock

always #5 clk = ~clk;

initial begin
$monitor("Time=%0t | Reset(move_idle)=%b | X=%b | State=%b", $time, reset_in, X, state);

// inits
clk = 0;
reset_in = 0;
X = 0;

// In your main code, move_idle (reset) puts the brain in IDLE
$display("Reset");
#15 reset_in = 1; 
#10 reset_in = 0;
#20; 

//state Idle to Wash
$display("IDLE to WASH ");
X = 1; #10; X = 0; #40; 
        
//Wash to Rinse
$display("WASH to RINSE ");
X = 1; #10; X = 0; #40;
        
// Rinse to Spin
$display("RINSE to SPIN");
X = 1; #10; X = 0; #40;
        
// State Spin to End
$display("SPIN to END ");
X = 1; #10; X = 0; #40;

//simulates pressing the button after the buzzer goes off
$display("END to IDLE ");
reset_in = 1; #10; reset_in = 0; #40;

//Mid Reset
$display("Mid Reset");
X = 1; #10; X = 0; #20; //go to WASH
reset_in = 1; #10; reset_in = 0; 
#40;

$finish;
end

endmodule
