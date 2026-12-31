// LED BLINKER, full version. The same circuit, but the numbers are settings.
module blinky #(
    parameter int HALF_PERIOD = 12_000_000    // ticks between flips (a default)
) (
    input  logic clk,
    input  logic rst,
    output logic led
);
    localparam int W = $clog2(HALF_PERIOD);               // bits needed
    localparam logic [W-1:0] LAST = W'(HALF_PERIOD - 1);  // last count

    logic [W-1:0] count;

    always_ff @(posedge clk) begin
        if (rst) begin
            count <= '0;
            led   <= 1'b0;
        end else if (count == LAST) begin
            count <= '0;
            led   <= ~led;
        end else begin
            count <= count + 1'b1;
        end
    end
endmodule
