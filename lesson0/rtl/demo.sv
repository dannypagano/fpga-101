// The same sum twice: once as plain logic, once stored in a register.
module demo (
    input  logic       clk,
    input  logic       rst,
    input  logic [3:0] a,
    input  logic [3:0] b,
    output logic [3:0] sum,     // plain logic: follows a and b
    output logic [3:0] sum_q    // register: changes only on a tick
);
    assign sum = a + b;

    always_ff @(posedge clk) begin
        if (rst) sum_q <= 4'd0;
        else     sum_q <= sum;
    end
endmodule
