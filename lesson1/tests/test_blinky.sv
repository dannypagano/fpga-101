// Test bench for the blinker. It plays the outside world: it makes the clock,
// controls rst, and checks led after every tick. You don't need to change it.
module test_blinky;
    logic clk = 0, rst = 1, led;
    always #5 clk = ~clk;                // one tick every 10 ns

    blinky dut (.clk, .rst, .led);

    logic should;

    initial begin
        $dumpfile("blinky.vcd");
        $dumpvars(0, test_blinky);

        repeat (3) @(posedge clk);       // hold reset for 3 ticks
        @(negedge clk) rst = 0;          // let go halfway between ticks

        $display("Checking 40 ticks. The LED should flip every 5 ticks.");
        for (int tick = 1; tick <= 40; tick++) begin
            @(negedge clk);              // look halfway between ticks
            should = ((tick / 5) % 2) == 1;
            if (led !== should) begin
                $display("STOPPED after tick %0d: led is %b, but it should be %b", tick, led, should);
                $finish;
            end
        end
        $display("PASS: blinky");
        $finish;
    end
endmodule
