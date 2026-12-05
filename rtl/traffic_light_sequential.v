`timescale 1ns/1ps

module traffic_light_sequential (
    input  wire       clk,
    input  wire       reset,
    output reg [2:0] light
);

    // State encoding
    localparam S0 = 2'b00;
    localparam S1 = 2'b01;
    localparam S2 = 2'b10;

    // Light encoding
    localparam RED    = 3'b100;
    localparam GREEN  = 3'b010;
    localparam YELLOW = 3'b001;

    reg [1:0] state;

    // Sequential state and output logic
    always @(posedge clk or posedge reset) begin

        if (reset) begin
            state <= S0;
            light <= GREEN;
        end

        else begin
            case (state)

                S0: begin
                    state <= S1;
                    light <= YELLOW;
                end

                S1: begin
                    state <= S2;
                    light <= RED;
                end

                S2: begin
                    state <= S0;
                    light <= GREEN;
                end

                default: begin
                    state <= S0;
                    light <= GREEN;
                end

            endcase
        end

    end

endmodule
