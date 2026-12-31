// VIDEO TIMING, full version. The same circuit with real 1080p numbers.
// At 60 frames a second it needs a 148.5 MHz clock.
module video_timing #(
    // along a line, in ticks       // down a frame, in lines
    parameter int H_PICTURE = 1920, parameter int V_PICTURE = 1080,
    parameter int H_GAP1    = 88,   parameter int V_GAP1    = 4,
    parameter int H_SYNC    = 44,   parameter int V_SYNC    = 5,
    parameter int H_GAP2    = 148,  parameter int V_GAP2    = 36
) (
    input  logic        clk,
    input  logic        rst,
    output logic [11:0] x,
    output logic [11:0] y,
    output logic        visible,
    output logic        hsync,
    output logic        vsync
);
    localparam int H_TOTAL = H_PICTURE + H_GAP1 + H_SYNC + H_GAP2;   // 2200
    localparam int V_TOTAL = V_PICTURE + V_GAP1 + V_SYNC + V_GAP2;   // 1125

    logic line_end;
    assign line_end = (x == 12'(H_TOTAL - 1));

    always_ff @(posedge clk) begin
        if (rst)           x <= '0;
        else if (line_end) x <= '0;
        else               x <= x + 1'b1;
    end

    always_ff @(posedge clk) begin
        if (rst) y <= '0;
        else if (line_end) begin
            if (y == 12'(V_TOTAL - 1)) y <= '0;
            else                       y <= y + 1'b1;
        end
    end

    assign visible = (x < 12'(H_PICTURE)) && (y < 12'(V_PICTURE));
    assign hsync   = (x >= 12'(H_PICTURE + H_GAP1)) && (x < 12'(H_PICTURE + H_GAP1 + H_SYNC));
    assign vsync   = (y >= 12'(V_PICTURE + V_GAP1)) && (y < 12'(V_PICTURE + V_GAP1 + V_SYNC));
endmodule
