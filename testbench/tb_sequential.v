`timescale 1ns/1ps

module tb_sequential;

    reg clk;
    reg reset;
    wire [2:0] light;

    traffic_light_sequential dut (
        .clk(clk),
        .reset(reset),
        .light(light)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        #60;

        reset = 1;
        #10;

        reset = 0;

        #40;

        $finish;
    end

endmodule
