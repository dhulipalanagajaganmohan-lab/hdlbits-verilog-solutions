module top_module (
    input clk,
    input enable,
    input S,
    input A, B, C,
    output Z
);

    reg [7:0] Q;

    // 8-bit shift register: shifts S into Q[0] when enabled
    always @(posedge clk) begin
        if (enable)
            Q <= {Q[6:0], S};
    end

    // 8-to-1 multiplexer addressed by {A, B, C}
    assign Z = Q[{A, B, C}];

endmodule
