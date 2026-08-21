module smart_street_light (
    input        clk,
    input        reset,
    input        night,
    input        motion,

    output reg       light_on,
    output reg [1:0] brightness
);

    // Brightness definitions
    parameter OFF    = 2'b00;
    parameter DIM    = 2'b01;
    parameter BRIGHT = 2'b10;

    // Controller
    always @(posedge clk or posedge reset) begin

        if (reset) begin
            light_on  <= 1'b0;
            brightness <= OFF;
        end

        else begin

            // Daytime
            if (!night) begin
                light_on   <= 1'b0;
                brightness <= OFF;
            end

            // Night with motion
            else if (motion) begin
                light_on   <= 1'b1;
                brightness <= BRIGHT;
            end

            // Night without motion
            else begin
                light_on   <= 1'b1;
                brightness <= DIM;
            end

        end

    end

endmodule