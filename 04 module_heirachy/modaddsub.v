module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);

    wire [31:0] b_xor;
    wire carry_mid;

    // Invert b when sub = 1, pass b unchanged when sub = 0
    assign b_xor = b ^ {32{sub}};

    // Lower 16-bit adder (cin = sub adds the +1 for two's complement)
    add16 adder_lo (
        .a(a[15:0]),
        .b(b_xor[15:0]),
        .cin(sub),
        .sum(sum[15:0]),
        .cout(carry_mid)
    );

    // Upper 16-bit adder
    add16 adder_hi (
        .a(a[31:16]),
        .b(b_xor[31:16]),
        .cin(carry_mid),
        .sum(sum[31:16]),
        .cout() // Unused
    );

endmodule
