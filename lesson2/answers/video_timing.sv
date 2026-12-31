// VIDEO TIMING, teaching version. Everything you need is in this file.
//
// A tiny screen, small enough to check by eye:
//   Each line is 12 ticks:  x = 0 to 7 picture, 8 gap, 9 and 10 hsync, 11 gap
//   Each frame is 7 lines:  y = 0 to 3 picture, 4 gap, 5 vsync, 6 gap
//
// The test bench (tests/test_video_timing.sv) drives clk and rst.
// It then draws your screen as text.
module video_timing (
    input  logic       clk,
    input  logic       rst,        // 1 = go back to the top left
    output logic [3:0] x,          // position along the line, 0 to 11
    output logic [2:0] y,          // which line, 0 to 6
    output logic       visible,    // 1 = this spot is part of the picture
    output logic       hsync,      // 1 = "start a new line"
    output logic       vsync       // 1 = "start a new frame"
);
    // This is your counter from lesson 1, with a line of 12. It is finished.
    logic line_end;
    assign line_end = (x == 11);

    always_ff @(posedge clk) begin
        if (rst)           x <= 0;
        else if (line_end) x <= 0;
        else               x <= x + 1;
    end

    always_ff @(posedge clk) begin
        if (rst)               y <= 0;
        else if (line_end) begin
            if (y == 6)        y <= 0;
            else               y <= y + 1;
        end
    end

    assign visible = (x < 8) && (y < 4);
    assign hsync   = (x >= 9) && (x < 11);
    assign vsync   = (y == 5);
endmodule
