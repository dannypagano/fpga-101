// SOLUTION: count pixels along one video line.
//
// While enable is high, x goes 0, 1, 2 ... LINE_LENGTH-1, then back to 0.
// While enable is low, x holds its value.
// line_end is high only while x is on the last pixel AND enable is high.
// rst puts x back to 0.
module pixel_counter #(
    parameter int LINE_LENGTH = 2200
) (
    input  logic clk,
    input  logic rst,
    input  logic enable,
    output logic [$clog2(LINE_LENGTH)-1:0] x,
    output logic line_end
);
    localparam int W = $clog2(LINE_LENGTH);
    localparam logic [W-1:0] LAST = W'(LINE_LENGTH - 1);

    assign line_end = enable && (x == LAST);

    always_ff @(posedge clk) begin
        if (rst)           x <= '0;
        else if (line_end) x <= '0;
        else if (enable)   x <= x + 1'b1;
    end
endmodule
