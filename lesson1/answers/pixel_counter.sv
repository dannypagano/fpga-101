// PIXEL COUNTER, teaching version. Everything you need is in this file.
//
// It counts along one line of a display. The line here is 10 pixels long,
// so the pixels are numbered 0 to 9.
//
// The test bench (tests/test_pixel_counter.sv) plays the outside world.
// It drives the three inputs. Your code drives the two outputs.
module pixel_counter (
    input  logic       clk,
    input  logic       rst,        // 1 = go back to pixel 0
    input  logic       enable,     // 1 = go, 0 = pause
    output logic [3:0] x,          // the pixel we are on (4 bits, 0 to 15)
    output logic       line_end    // 1 = the next tick finishes the line
);

    always_ff @(posedge clk) begin
        if (rst)                x <= 0;
        else if (enable) begin
            if (x == 9)         x <= 0;
            else                x <= x + 1;
        end
    end

    assign line_end = (x == 9) && enable;
endmodule
