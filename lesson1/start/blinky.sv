// LED BLINKER, teaching version. Everything you need is in this file.
//
// It counts 0, 1, 2, 3, 4 and flips the LED each time it goes back to 0.
//
// The test bench (tests/test_blinky.sv) plays the outside world.
// It makes the clock, and holds rst at 1 for the first 3 ticks.
module blinky (
    input  logic clk,
    input  logic rst,        // 1 = start over
    output logic led
);
    logic [2:0] count;       // 3 bits, so it can hold 0 to 7

    always_ff @(posedge clk) begin
        if (rst) begin
            count <= 0;
            led   <= 0;
        end else if (count == 4) begin
            count <= 0;
            led   <= ~led;
        end else begin
            count <= count + 1;
        end
    end
endmodule
