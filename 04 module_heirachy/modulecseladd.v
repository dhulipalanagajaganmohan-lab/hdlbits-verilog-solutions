module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);

    wire sel;
    wire [15:0] sum_hi_0, sum_hi_1;

    // Lower 16-bit adder: produces sum[15:0] and select signal (carry-out)
    add16 adder_lo (
        .a(a[15:0]),
        .b(b[15:0]),
        .cin(1'b0),
        .sum(sum[15:0]),
        .cout(sel)
    );

    // Upper 16-bit adder assuming carry-in = 0
    add16 adder_hi_0 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b0),
        .sum(sum_hi_0),
        .cout() // Unused
    );

    // Upper 16-bit adder assuming carry-in = 1
    add16 adder_hi_1 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b1),
        .sum(sum_hi_1),
        .cout() // Unused
    );

    // 2-to-1 multiplexer selects the correct upper 16-bit sum
    assign sum[31:16] = sel ? sum_hi_1 : sum_hi_0;

endmodule
