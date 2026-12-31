// PIXEL COUNTER, full version. The same circuit for a line of any length.
module pixel_counter #(
    parameter int LINE_LENGTH = 2200          // pixels per line (a default)
) (
    input  logic clk,
    input  logic rst,
    input  logic enable,
    output logic [$clog2(LINE_LENGTH)-1:0] x,
    output logic line_end
);
    localparam int W = $clog2(LINE_LENGTH);               // bits needed
    localparam logic [W-1:0] LAST = W'(LINE_LENGTH - 1);  // last pixel

    always_ff @(posedge clk) begin
        if (rst)           x <= '0;
        else if (line_end) x <= '0;
        else if (enable)   x <= x + 1'b1;
    end

    assign line_end = (x == LAST) && enable;
endmodule
