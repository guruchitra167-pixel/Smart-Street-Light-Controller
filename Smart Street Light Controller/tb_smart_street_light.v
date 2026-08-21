`timescale 1ns/1ps

module tb_smart_street_light;

    reg clk;
    reg reset;
    reg night;
    reg motion;

    wire light_on;
    wire [1:0] brightness;

    // Instantiate Smart Street Light Controller
    smart_street_light uut (
        .clk(clk),
        .reset(reset),
        .night(night),
        .motion(motion),
        .light_on(light_on),
        .brightness(brightness)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Generate waveform
    initial begin
        $dumpfile("smart_street_light.vcd");
        $dumpvars(0, tb_smart_street_light);
    end

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | Night=%b | Motion=%b | Light_ON=%b | Brightness=%b",
            $time,
            night,
            motion,
            light_on,
            brightness
        );
    end

    initial begin

        // Initial values
        reset  = 1'b1;
        night  = 1'b0;
        motion = 1'b0;

        #10;

        reset = 1'b0;

        // ----------------------------------
        // Test 1: Daytime
        // ----------------------------------

        night  = 1'b0;
        motion = 1'b0;

        #10;

        // ----------------------------------
        // Test 2: Daytime with motion
        // Light should remain OFF
        // ----------------------------------

        night  = 1'b0;
        motion = 1'b1;

        #10;

        // ----------------------------------
        // Test 3: Night without motion
        // Light should be DIM
        // ----------------------------------

        night  = 1'b1;
        motion = 1'b0;

        #10;

        // ----------------------------------
        // Test 4: Night with motion
        // Light should be BRIGHT
        // ----------------------------------

        night  = 1'b1;
        motion = 1'b1;

        #10;

        // ----------------------------------
        // Test 5: Motion stops
        // Light returns to DIM
        // ----------------------------------

        motion = 1'b0;

        #10;

        // ----------------------------------
        // Test 6: Daytime again
        // Light OFF
        // ----------------------------------

        night = 1'b0;

        #10;

        $finish;

    end

endmodule