`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/24/2026 05:00:54 AM
// Design Name: 
// Module Name: main_tb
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



module main_tb();
reg clk;
reg reset;
reg [1:0] coins_switch;
reg fast_switch;
wire [3:0] an;
wire [6:0] seg;
wire led_blink;
wire buzzer;

main uut (.clk(clk), .reset(reset), .coins_switch(coins_switch), .fast_switch(fast_switch), 
.an(an), .seg(seg), .led_blink(led_blink), .buzzer(buzzer));

always #5 clk = ~clk;

task press_reset;
begin
reset = 1;
#2000000; 
reset = 0;
#1000000;
end
endtask

task toggle_coin;
input integer bit_index;
begin
coins_switch[bit_index] = 1;
#2000000; 
coins_switch[bit_index] = 0;
#2000000; 
end
endtask

initial begin
clk = 0;
reset = 0;
coins_switch = 2'b00;
fast_switch = 1; 
#100;
press_reset();
#1000;
toggle_coin(1); 
toggle_coin(1); 
toggle_coin(0); 
#10000; 

wait(uut.machine_state == 3'b001);
wait(uut.machine_state == 3'b010);
wait(uut.machine_state == 3'b011);
wait(uut.machine_state == 3'b100);
#100000; 
$finish;
end

initial begin
$monitor("Time: %0t | PayState: %b | MachState: %b | Seg: %b | An: %b", $time, uut.pay_state, uut.machine_state, seg, an);
end
endmodule
