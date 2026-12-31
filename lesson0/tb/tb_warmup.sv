// Self-checking test for the exercise. It checks one part at a time.
module tb_warmup;
    logic clk = 0, rst = 1, sel = 0, save = 0, level = 0, rise;
    logic [7:0] a = 0, b = 0, y, saved;
    always #5 clk = ~clk;

    warmup dut (.clk, .rst, .sel, .a, .b, .save, .level, .y, .saved, .rise);

    logic [7:0] want_y, want_saved = 0;  // what the outputs should be
    logic last_level = 0;

    initial begin
        $dumpfile("warmup.vcd");
        $dumpvars(0, tb_warmup);
        repeat (2) @(posedge clk);
        @(negedge clk) rst = 0;

        for (int part = 1; part <= 3; part++) begin
            for (int cycle = 0; cycle < 100; cycle++) begin
                a     = 8'($urandom);    // new inputs, away from the rising edge
                b     = 8'($urandom);
                sel   = 1'($urandom);
                save  = 1'($urandom);
                level = 1'($urandom);
                #1;                      // let plain logic settle

                want_y = sel ? b : a;
                if (part == 1 && y !== want_y)
                    $fatal(1, "Part 1: sel=%b a=%0d b=%0d, so y should be %0d, but it is %0d",
                           sel, a, b, want_y, y);
                if (part == 2 && saved !== want_saved)
                    $fatal(1, "Part 2: saved should be %0d, but it is %0d", want_saved, saved);
                if (part == 3 && rise !== (level && !last_level))
                    $fatal(1, "Part 3: level was %b and is now %b, so rise should be %b, but it is %b",
                           last_level, level, level && !last_level, rise);

                if (save) want_saved = want_y;   // what the next tick should store
                last_level = level;
                @(negedge clk);
            end
            $display("Part %0d works", part);
        end
        $display("PASS: warmup");
        $finish;
    end
endmodule
