module top_module (
    input [3:0] SW,
    input [3:0] KEY,
    output [3:0] LEDR
);
    // KEY[0] = clk, KEY[1] = E (enable), KEY[2] = L (load), KEY[3] = w (serial input)
    // SW[3:0] = R (parallel load data), LEDR[3:0] = Q (outputs)

    MUXDFF stage3 (.clk(KEY[0]), .w(KEY[3]),  .R(SW[3]), .E(KEY[1]), .L(KEY[2]), .Q(LEDR[3]));
    MUXDFF stage2 (.clk(KEY[0]), .w(LEDR[3]), .R(SW[2]), .E(KEY[1]), .L(KEY[2]), .Q(LEDR[2]));
    MUXDFF stage1 (.clk(KEY[0]), .w(LEDR[2]), .R(SW[1]), .E(KEY[1]), .L(KEY[2]), .Q(LEDR[1]));
    MUXDFF stage0 (.clk(KEY[0]), .w(LEDR[1]), .R(SW[0]), .E(KEY[1]), .L(KEY[2]), .Q(LEDR[0]));

endmodule

module MUXDFF (
    input clk,
    input w,
    input R,
    input E,
    input L,
    output reg Q
);
    always @(posedge clk) begin
        if (L)
            Q <= R;   // Parallel load (highest priority)
        else if (E)
            Q <= w;   // Shift in from previous stage (or serial input w)
        else
            Q <= Q;   // Hold current value
    end
endmodule
