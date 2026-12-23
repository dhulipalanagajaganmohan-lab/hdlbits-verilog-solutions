module top_module (
    input clk,
    input d,
    output q
);

    reg p, n;

    // Captures on the rising edge, compensating for n
    always @(posedge clk) begin
        p <= d ^ n;
    end

    // Captures on the falling edge, compensating for p
    always @(negedge clk) begin
        n <= d ^ p;
    end

    // Cancels out the other register's value on every edge
    assign q = p ^ n;

endmodule
