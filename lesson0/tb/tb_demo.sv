// Prints what demo does just before and just after each clock tick.
module tb_demo;
    logic clk = 0, rst = 1;
    logic [3:0] a = 0, b = 0, sum, sum_q;
    always #5 clk = ~clk;                // rising edges every 10 ns

    demo dut (.clk, .rst, .a, .b, .sum, .sum_q);

    task automatic try_sum(input logic [3:0] new_a, input logic [3:0] new_b);
        logic [3:0] old_q;
        old_q = sum_q;
        a = new_a;
        b = new_b;
        #1;                              // let plain logic settle
        $display("before tick   %2d  %2d   %2d     %2d", a, b, sum, sum_q);
        if (sum !== 4'(new_a + new_b) || sum_q !== old_q) $fatal(1, "wrong value before the tick");
        @(posedge clk);
        #1;
        $display("after tick    %2d  %2d   %2d     %2d", a, b, sum, sum_q);
        if (sum_q !== 4'(new_a + new_b)) $fatal(1, "wrong value after the tick");
        @(negedge clk);
    endtask

    initial begin
        $dumpfile("demo.vcd");
        $dumpvars(0, tb_demo);
        repeat (2) @(posedge clk);
        @(negedge clk) rst = 0;

        $display("               a   b  sum  sum_q");
        try_sum(2, 3);
        try_sum(4, 5);
        try_sum(9, 8);                   // 17 does not fit in 4 bits
        $display("PASS: demo");
        $finish;
    end
endmodule
