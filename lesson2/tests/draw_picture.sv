// Runs the full 1080p timing for one frame and saves the picture as a file.
// It uses full/video_timing.sv and your pattern. You don't need to change it.
module draw_picture;
    logic clk = 0, rst = 1, visible, hsync, vsync, red, green, blue;
    logic [11:0] x, y;
    always #5 clk = ~clk;

    video_timing timing (.clk, .rst, .x, .y, .visible, .hsync, .vsync);
    pattern      colors (.x, .y, .red, .green, .blue);

    logic [2:0] spots [1080][1920];
    int file, count = 0;

    function automatic void word32(input int value);     // lowest byte first
        for (int i = 0; i < 4; i++) $fwrite(file, "%c", 8'(value >> (8 * i)));
    endfunction

    initial begin
        repeat (2) @(posedge clk);
        @(negedge clk) rst = 0;
        #1;
        repeat (2200 * 1125) begin                       // one whole frame
            if (visible) begin
                spots[y[10:0]][x[10:0]] = {red, green, blue};
                count++;
            end
            @(negedge clk);
            #1;
        end

        file = $fopen("picture.bmp", "wb");              // a plain BMP image
        $fwrite(file, "BM");
        word32(54 + 1920 * 1080 * 3); word32(0); word32(54);
        word32(40); word32(1920); word32(1080); word32(32'h0018_0001);
        word32(0); word32(1920 * 1080 * 3); word32(2835); word32(2835); word32(0); word32(0);
        for (int row = 1079; row >= 0; row--)            // BMP starts at the bottom
            for (int col = 0; col < 1920; col++)
                $fwrite(file, "%c%c%c", spots[row][col][0] ? 8'hff : 8'h00,
                                        spots[row][col][1] ? 8'hff : 8'h00,
                                        spots[row][col][2] ? 8'hff : 8'h00);
        $fclose(file);
        $display("Saved picture.bmp (%0d pixels)", count);
        $finish;
    end
endmodule
