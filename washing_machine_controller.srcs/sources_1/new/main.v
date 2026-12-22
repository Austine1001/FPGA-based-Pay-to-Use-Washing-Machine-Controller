`timescale 1ns / 1ps

module main(
    input wire clk,           // from board
    input wire reset,         // ss button  sw15
    input wire [1:0] coins_switch, // sw0 = 1 cedi, sw1 = 2 cedi
    input wire fast_switch,   // sw14

    output wire [3:0] an,
    output wire [6:0] seg,
    output wire led_blink,
    output wire buzzer
);
    
    // Debouncing
    wire clean_reset;
    wire [1:0] clean_coins;
    debouncer db_reset(.clk(clk), .noisy_in(reset), .clean_out(clean_reset));
    debouncer db_coin1(.clk(clk), .noisy_in(coins_switch[0]), .clean_out(clean_coins[0]));
    debouncer db_coin2(.clk(clk), .noisy_in(coins_switch[1]), .clean_out(clean_coins[1]));
    

    wire tick_1s;
    wire [2:0] pay_state;
    wire [2:0] machine_state;
    
    wire tc_wash, tc_rinse, tc_spin;
    wire [5:0] count_wash, count_rinse, count_spin;
    wire activate = (pay_state == 3'b101);
    
    // SS manager vars
    wire pause_signal;
    wire move_idle;
    wire ss_led_internal;
    
    wire counter_enable = activate && !pause_signal && tick_1s;
    
    // 7seg logic vars
    reg [19:0] scan_count = 0; 
    wire [1:0] active_digit;
    reg [3:0] an_reg;
    reg [6:0] seg_reg;
     
    one_sec_timer timer(.clk(clk), .reset(clean_reset), .fast_switch(fast_switch), .tick(tick_1s));
    
    ss_manager ss_ctrl(
        .clk(clk), 
        .ss_button(clean_reset),
        .state(machine_state),
        .tick(tick_1s), 
        .pause(pause_signal), 
        .sys_reset(move_idle),
        .led(ss_led_internal)
    ); 

    payment_fsm pay(.clk(clk), .reset(move_idle), .X(clean_coins), .state(pay_state)); // Debounced
    
    // Wash counter
    cycle_counter #(.max_time(55)) wash_c (
        .clk(clk), .reset(move_idle || machine_state != 3'b001), 
        .enable(counter_enable && (machine_state == 3'b001)), 
        .count(count_wash), .count_done(tc_wash)
    );
    
    // Rinse counter
    cycle_counter #(.max_time(15)) rinse_c (
        .clk(clk), .reset(move_idle || machine_state != 3'b010), 
        .enable(counter_enable && (machine_state == 3'b010)), 
        .count(count_rinse), .count_done(tc_rinse)
    );
    
    // Spin counter
    cycle_counter #(.max_time(5)) spin_c (
        .clk(clk), .reset(move_idle || machine_state != 3'b011), 
        .enable(counter_enable && (machine_state == 3'b011)), 
        .count(count_spin), .count_done(tc_spin)
    );
    
    // Washing Machine input X selection
    reg mux_x;
    always @(*) begin
        case (machine_state)
            3'b000: mux_x = activate; //From Money FSM
            3'b001: mux_x = tc_wash; //From wash counter (55s)
            3'b010: mux_x = tc_rinse; //From rinse counter (15s)
            3'b011: mux_x = tc_spin; //From spin counter (5s)
            3'b100: mux_x = move_idle; //From SS button
            default: mux_x = 0;
        endcase
    end

    washing_machine_fsm brain (
        .clk(clk), .reset(move_idle), .X(mux_x), .state(machine_state)
    );
    
    //Buzzer Logic
    reg [25:0] beep_counter = 0;
    wire beep_enable = beep_counter[25]; // slow toggle
    
    reg buzz_reg;
    always @(posedge clk) begin
    if (machine_state == 3'b100) begin
        beep_counter <= beep_counter + 1;
        buzz_reg <= beep_counter[25];
    end else begin
        beep_counter <=0;
        buzz_reg<=0;
    end
    end
        
    // 7seg persistence of vision
    always @(posedge clk) scan_count <= scan_count + 1;
    assign active_digit = scan_count[19:18];
    
    reg [5:0] current_count;
    always @(*) begin
        case (machine_state)
            3'b001: current_count = count_wash;
            3'b010: current_count = count_rinse;
            3'b011: current_count = count_spin;
            default: current_count = 6'd0;
        endcase
    end
    
    wire [3:0] tens = current_count / 10;
    wire [3:0] ones = current_count % 10;
    wire [3:0] money_left = 4'd5 - {1'b0, pay_state};
    
    function [6:0] decode_7s(input[3:0] num);
        case (num)
            4'h0: decode_7s = 7'b1000000;
            4'h1: decode_7s = 7'b1111001;
            4'h2: decode_7s = 7'b0100100;
            4'h3: decode_7s = 7'b0110000;
            4'h4: decode_7s = 7'b0011001;
            4'h5: decode_7s = 7'b0010010;
            4'h6: decode_7s = 7'b0000010;
            4'h7: decode_7s = 7'b1111000;
            4'h8: decode_7s = 7'b0000000;
            4'h9: decode_7s = 7'b0010000;
            default: decode_7s = 7'b1111111;
        endcase
    endfunction 
    
    always @(*) begin
        case (active_digit)
            2'b00: begin //digit 0 (counter ones and money left to reach 5 cedis) 
                an_reg = 4'b1110;  
                if (machine_state == 3'b100) seg_reg = 7'b0100001; //'d' for End
                else seg_reg = decode_7s((machine_state == 0) ? money_left : ones);
            end
            2'b01: begin //digit 1 (counter tens or 'd' for add or 'n' for end)
                an_reg = 4'b1101;
                if (machine_state == 3'b000) seg_reg = 7'b0100001; //'d' for add 
                else if (machine_state == 3'b100) seg_reg = 7'b0101011; // 'n' for end
                else seg_reg = decode_7s(tens);
            end
            2'b11: begin //digit 3 (A for Add)
                an_reg = 4'b0111;
                if (machine_state == 3'b000) seg_reg = 7'b0001000; //A for add
                else seg_reg = 7'b1111111;
            end
            2'b10: begin //digit 2 ('d' for Add, 'E' for End, 'L' for lauder, 'r' for rinse, 'S' for spin
                an_reg = 4'b1011;
                case (machine_state)
                    3'b000: seg_reg = 7'b0100001; //'d'for Add
                    3'b001: seg_reg = 7'b1000111; //'L' for launder
                    3'b010: seg_reg = 7'b0101111; //'r' for rinse
                    3'b011: seg_reg = 7'b0010010; //'S' for spin
                    3'b100: seg_reg = 7'b0000110; //'E' for end
                    default: seg_reg = 7'b1111111;
                endcase
            end
        endcase
    end
    
    // Outputs
    assign an = an_reg;
    assign seg = seg_reg;
    assign led_blink = ss_led_internal;
    assign buzzer = buzz_reg;

endmodule