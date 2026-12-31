// Runs the full versions with small settings, so the simulation is short.
module test_full;
    logic clk = 0, rst = 1, enable = 1, led, line_end;
    logic [3:0] x;
    always #5 clk = ~clk;

    // The #( ) part replaces the defaults written in full/*.sv.
    blinky        #(.HALF_PERIOD(5))  blinker (.clk, .rst, .led);
    pixel_counter #(.LINE_LENGTH(10)) counter (.clk, .rst, .enable, .x, .line_end);

    int want = 0, bad = 0;

    initial begin
        $dumpfile("full.vcd");
        $dumpvars(0, test_full);
        repeat (3) @(posedge clk);
        @(negedge clk) rst = 0;
        for (int tick = 1; tick <= 200; tick++) begin
            enable = ($urandom_range(3) != 0);
            #1;
            if (int'(x) != want || line_end !== (enable && want == 9)) bad++;
            if (enable) want = (want == 9) ? 0 : want + 1;
            @(negedge clk);
            if (led !== (((tick / 5) % 2) == 1)) bad++;
        end
        if (bad == 0) $display("PASS: full versions, with HALF_PERIOD = 5 and LINE_LENGTH = 10");
        else          $display("STOPPED: %0d checks were wrong", bad);
        $finish;
    end
endmodule
