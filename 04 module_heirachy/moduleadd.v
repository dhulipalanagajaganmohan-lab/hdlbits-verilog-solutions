module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);

    wire carry_mid;

    // Lower 16-bit adder (carry-in is 0)
    add16 adder_lo (
        .a(a[15:0]),
        .b(b[15:0]),
        .cin(1'b0),
        .sum(sum[15:0]),
        .cout(carry_mid)
    );

    // Upper 16-bit adder (carry-in comes from lower adder's cout)
    add16 adder_hi (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(carry_mid),
        .sum(sum[31:16]),
        .cout() // Unused, left unconnected
    );

endmodule
