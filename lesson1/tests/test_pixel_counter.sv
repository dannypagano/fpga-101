// Test bench for the pixel counter. It drives clk, rst and enable, and checks
// your outputs one part at a time. You don't need to change it.
module test_pixel_counter;
    logic clk = 0, rst = 1, enable = 1, line_end;
    logic [3:0] x;
    always #5 clk = ~clk;                // one tick every 10 ns

    pixel_counter dut (.clk, .rst, .enable, .x, .line_end);

    int want_x;                          // what x should be
    logic want_end;
    int part, tick;
    string rows[$];                      // the last few moments, for the report

    task stop(input string why);
        $display("");
        $display("STOPPED in part %0d: %s", part, why);
        $display("");
        $display("Just before each tick:");
        if (part == 3) $display("  tick  enable   x   line_end  should be");
        else           $display("  tick  enable   x   should be");
        foreach (rows[i]) $display("%s", rows[i]);
        $finish;
    endtask

    task check;
        want_end = enable && (want_x == 9);
        if (part == 3) rows.push_back($sformatf("  %4d     %b    %2d      %b          %b", tick, enable, x, line_end, want_end));
        else           rows.push_back($sformatf("  %4d     %b    %2d       %2d", tick, enable, x, want_x));
        if (rows.size() > 4) void'(rows.pop_front());
        if (int'(x) != want_x)
            stop($sformatf("x is %0d, but it should be %0d", x, want_x));
        else if (part == 3 && line_end !== want_end)
            stop($sformatf("line_end is %b, but it should be %b", line_end, want_end));
    endtask

    initial begin
        $dumpfile("pixel_counter.vcd");
        $dumpvars(0, test_pixel_counter);

        for (part = 1; part <= 3; part++) begin
            rst = 1;                     // start each part from pixel 0
            enable = 1;
            repeat (2) @(posedge clk);
            @(negedge clk) rst = 0;
            want_x = 0;
            rows.delete();
            for (tick = 1; tick <= 100; tick++) begin
                // Part 1 never pauses. Parts 2 and 3 pause at random.
                enable = (part == 1) || ($urandom_range(3) != 0);
                #1 check;                // let assign lines settle, then look
                if (enable) want_x = (want_x == 9) ? 0 : want_x + 1;
                @(negedge clk);
            end
            case (part)
                1: $display("Part 1 works: x counts 0 to 9 and wraps");
                2: $display("Part 2 works: x waits while enable is 0");
                3: $display("Part 3 works: line_end marks the last pixel");
            endcase
        end
        $display("PASS: pixel_counter");
        $finish;
    end
endmodule
