// Counts one frame of the full timing and compares it with the 1080p numbers.
module test_full;
    logic clk = 0, rst = 1, visible, hsync, vsync;
    logic [11:0] x, y;
    always #5 clk = ~clk;

    video_timing dut (.clk, .rst, .x, .y, .visible, .hsync, .vsync);

    int n_visible = 0, n_hsync = 0, n_vsync = 0;

    initial begin
        repeat (2) @(posedge clk);
        @(negedge clk) rst = 0;
        #1;
        repeat (2200 * 1125) begin
            if (visible) n_visible++;
            if (hsync)   n_hsync++;
            if (vsync)   n_vsync++;
            @(negedge clk);
            #1;
        end
        $display("One frame: %0d picture spots, %0d hsync ticks, %0d vsync ticks", n_visible, n_hsync, n_vsync);
        if (n_visible == 1920 * 1080 && n_hsync == 44 * 1125 && n_vsync == 5 * 2200 && x == 0 && y == 0)
            $display("PASS: full 1080p timing");
        else
            $display("STOPPED: these don't match 1080p");
        $finish;
    end
endmodule
