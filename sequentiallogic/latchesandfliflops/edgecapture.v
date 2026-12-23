module top_module (
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

    reg [31:0] in_d; // Stores the input from the previous clock cycle

    always @(posedge clk) begin
        in_d <= in;
        if (reset)
            out <= 32'b0;
        else
            out <= out | (~in & in_d); // Set bit on 1 -> 0 transition and hold
    end

endmodule
