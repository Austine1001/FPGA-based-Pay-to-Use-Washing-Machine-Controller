`timescale 1ns / 1ps

module tb_main();

    // 1. Signals for the UUT (Unit Under Test)
    reg clk;
    reg reset;
    reg [1:0] coins_switch;
    reg fast_switch;

    wire [3:0] an;
    wire [6:0] seg;
    wire led_blink;
    wire ss_led_stat;

    // 2. Instantiate the main module
    main uut (
        .clk(clk), 
        .reset(reset), 
        .coins_switch(coins_switch), 
        .fast_switch(fast_switch), 
        .an(an), 
        .seg(seg), 
        .led_blink(led_blink), 
        .ss_led_stat(ss_led_stat)
    );

    // 3. Clock Generation (100MHz = 10ns period)
    always #5 clk = ~clk;

    // 4. Stimulus Process
    initial begin
        // Initialize everything
        clk = 0;
        reset = 0;
        coins_switch = 2'b00;
        fast_switch = 1; // MUST be 1 for simulation to finish quickly

        // Step A: System Reset
        #100;
        reset = 1;      // Press the button
        #100;
        reset = 0;      // Release the button
        #100;

        // Step B: Pay 5 Cedis (Simulate user flipping switches)
        // Insert 2 units
        coins_switch = 2'b10; #200; 
        coins_switch = 2'b00; #200;
        
        // Insert 2 more units (Total 4)
        coins_switch = 2'b10; #200;
        coins_switch = 2'b00; #200;
        
        // Insert 1 more unit (Total 5 - Activate!)
        $display("Payment complete. Starting cycles...");
        coins_switch = 2'b01; #200;
        coins_switch = 2'b00; #500;

        // Step C: Wait for the cycle to end
        // We monitor the internal 'machine_state' signal
        wait(uut.machine_state == 3'b100); 
        $display("Laundry finished! State: END");

        // Step D: Reset the machine to return to IDLE
        #1000;
        reset = 1;
        #100;
        reset = 0;

        #500;
        $display("Simulation complete.");
        $finish;
    end

    // 5. Debug Monitor
    initial begin
        $monitor("Time: %0t | State: %b | Segments: %b | Anodes: %b", 
                 $time, uut.machine_state, seg, an);
    end

endmodule