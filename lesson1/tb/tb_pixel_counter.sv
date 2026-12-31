// Self-checking test for the exercise. You should not need to change it.
module tb_pixel_counter;
    localparam int LINE_LENGTH = 10;

    logic clk = 0, rst = 1, enable = 0, line_end;
    logic [$clog2(LINE_LENGTH)-1:0] x;
    always #5 clk = ~clk;

    pixel_counter #(.LINE_LENGTH(LINE_LENGTH)) dut (.clk, .rst, .enable, .x, .line_end);

    int model = 0;                       // what x should be
    int lines = 0;

    initial begin
        $dumpfile("pixel_counter.vcd");
        $dumpvars(0, tb_pixel_counter);

        repeat (3) @(posedge clk);
        @(negedge clk) rst = 0;

        for (int cycle = 0; cycle < 200; cycle++) begin
            enable = (cycle < 40) || ($urandom_range(3) != 0);  // steady, then random gaps
            #1;                          // let plain logic settle
            if (int'(x) != model)
                $fatal(1, "cycle %0d: x is %0d, expected %0d", cycle, x, model);
            if (line_end !== (enable && model == LINE_LENGTH - 1))
                $fatal(1, "cycle %0d: x is %0d, enable is %b, line_end is %b (wrong)",
                       cycle, x, enable, line_end);
            if (line_end) lines++;
            if (enable) model = (model == LINE_LENGTH - 1) ? 0 : model + 1;
            @(negedge clk);
        end

        rst = 1;                         // reset must work mid-line too
        @(negedge clk);
        if (x != 0) $fatal(1, "x is %0d after reset, expected 0", x);
        if (lines < 5) $fatal(1, "only %0d lines finished", lines);
        $display("PASS: pixel_counter (%0d lines)", lines);
        $finish;
    end
endmodule
