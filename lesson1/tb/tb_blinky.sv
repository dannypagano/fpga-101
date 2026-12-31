// Self-checking test for blinky. It ends with PASS or an error.
module tb_blinky;
    localparam int HALF_PERIOD = 5;      // tiny, so the simulation is short

    logic clk = 0, rst = 1, led;
    always #5 clk = ~clk;                // one clock cycle = 10 ns

    blinky #(.HALF_PERIOD(HALF_PERIOD)) dut (.clk, .rst, .led);

    logic expected;

    initial begin
        $dumpfile("blinky.vcd");
        $dumpvars(0, tb_blinky);

        repeat (3) @(posedge clk);       // hold reset for 3 cycles
        @(negedge clk) rst = 0;          // change inputs away from the clock edge

        for (int cycle = 1; cycle <= 40; cycle++) begin
            @(negedge clk);              // look halfway between clock edges
            expected = ((cycle / HALF_PERIOD) % 2) == 1;
            if (led !== expected)
                $fatal(1, "cycle %0d: led is %b, expected %b", cycle, led, expected);
        end
        $display("PASS: blinky");
        $finish;
    end
endmodule
