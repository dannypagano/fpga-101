// Toggles an LED every HALF_PERIOD clock cycles.
module blinky #(
    parameter int HALF_PERIOD = 12_000_000
) (
    input  logic clk,
    input  logic rst,
    output logic led
);
    localparam int W = $clog2(HALF_PERIOD);   // bits needed to count that far
    localparam logic [W-1:0] LAST = W'(HALF_PERIOD - 1);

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
