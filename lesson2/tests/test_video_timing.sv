// Test bench for the tiny screen. It drives clk and rst, checks your outputs
// one part at a time, and draws the screen. You don't need to change it.
module test_video_timing;
    logic clk = 0, rst = 1, visible, hsync, vsync;
    logic [3:0] x;
    logic [2:0] y;
    always #5 clk = ~clk;                // one tick every 10 ns

    video_timing dut (.clk, .rst, .x, .y, .visible, .hsync, .vsync);

    int wx, wy, part;                    // where we should be
    logic failed = 0;
    string row;

    task stop(input string why);
        $display("");
        $display("STOPPED in part %0d, at x = %0d on line %0d: %s", part, wx, wy, why);
        failed = 1;
    endtask

    task restart;
        rst = 1;
        repeat (2) @(posedge clk);
        @(negedge clk) rst = 0;
        #1;
    endtask

    task draw;                           // one frame, one letter per tick
        restart();
        $display("");
        $display("Your screen, one letter per tick:");
        for (int l = 0; l < 7; l++) begin
            row = "";
            for (int p = 0; p < 12; p++) begin
                row = {row, visible ? "#" : (hsync && vsync) ? "B" : hsync ? "H" : vsync ? "V" : "."};
                @(negedge clk);
                #1;
            end
            $display("  line %0d  %s", l, row);
        end
        $display("  # picture   H hsync   V vsync   B both   . gap");
    endtask

    initial begin
        $dumpfile("video_timing.vcd");
        $dumpvars(0, test_video_timing);

        for (part = 1; part <= 3 && !failed; part++) begin
            restart();
            for (int tick = 0; tick < 3 * 84 && !failed; tick++) begin   // three frames
                wx = tick % 12;
                wy = (tick / 12) % 7;
                if (int'(x) != wx)
                    stop($sformatf("x is %0d", x));
                else if (int'(y) != wy)
                    stop($sformatf("y is %0d, but it should be %0d", y, wy));
                else if (part == 2 && visible !== (wx < 8 && wy < 4))
                    stop($sformatf("visible is %b, but it should be %b", visible, wx < 8 && wy < 4));
                else if (part == 3 && hsync !== (wx == 9 || wx == 10))
                    stop($sformatf("hsync is %b, but it should be %b", hsync, wx == 9 || wx == 10));
                else if (part == 3 && vsync !== (wy == 5))
                    stop($sformatf("vsync is %b, but it should be %b", vsync, wy == 5));
                @(negedge clk);
                #1;
            end
            if (!failed) case (part)
                1: $display("Part 1 works: y counts the lines");
                2: $display("Part 2 works: visible marks the picture");
                3: $display("Part 3 works: hsync and vsync are in the right place");
            endcase
        end
        if (!failed || part > 2) draw();
        $display("");
        if (!failed) $display("PASS: video_timing");
        $finish;
    end
endmodule
