module top_module(
    input clk,
    input reset,    // Active-high synchronous reset to 32'h1
    output reg [31:0] q
);

    always @(posedge clk) begin
        if (reset) begin
            q <= 32'h1;
        end else begin
            // Default: shift right by 1 bit
            q <= q[31:1];

            // Override tapped positions (1-indexed taps at 32, 22, 2, 1)
            q[31] <= 1'b0 ^ q[0];   // Tap at position 32
            q[21] <= q[22] ^ q[0];  // Tap at position 22
            q[1]  <= q[2]  ^ q[0];  // Tap at position 2
            q[0]  <= q[1]  ^ q[0];  // Tap at position 1
        end
    end

endmodule
