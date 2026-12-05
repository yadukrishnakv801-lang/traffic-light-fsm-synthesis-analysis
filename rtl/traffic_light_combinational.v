`timescale 1ns/1ps

module traffic_light_combinational (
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
    reg [1:0] next_state;

    // State register
    always @(posedge clk or posedge reset) begin

        if (reset)
            state <= S0;
        else
            state <= next_state;

    end

    // Next-state combinational logic
    always @(*) begin

        case (state)

            S0:
                next_state = S1;

            S1:
                next_state = S2;

            S2:
                next_state = S0;

            default:
                next_state = S0;

        endcase

    end

    // Moore output combinational logic
    always @(*) begin

        case (state)

            S0:
                light = GREEN;

            S1:
                light = YELLOW;

            S2:
                light = RED;

            default:
                light = RED;

        endcase

    end

endmodule
