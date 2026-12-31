// EXERCISE: a selector, a register that holds, and an edge detector.
//
// Part 1: y is b when sel is 1, and a when sel is 0. Plain logic.
// Part 2: saved stores y on a tick when save is 1. Otherwise it holds.
// Part 3: rise is 1 when level is 1 now but was 0 at the last tick.
// rst is already handled for you.
module warmup (
    input  logic       clk,
    input  logic       rst,
    input  logic       sel,
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic       save,
    input  logic       level,
    output logic [7:0] y,
    output logic [7:0] saved,
    output logic       rise
);
    logic level_q;                       // level, as it was at the last tick

    // TODO 1: choose between a and b.
    assign y = a;

    always_ff @(posedge clk) begin
        if (rst) begin
            saved   <= 8'd0;
            level_q <= 1'b0;
        end else begin
            // TODO 2: store y, but only when save is 1.
            saved   <= 8'd0;
            // TODO 3a: remember level for next time.
            level_q <= 1'b0;
        end
    end

    // TODO 3b: compare level with level_q.
    assign rise = 1'b0;
endmodule
