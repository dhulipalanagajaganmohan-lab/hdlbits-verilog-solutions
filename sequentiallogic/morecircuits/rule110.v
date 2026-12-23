module top_module(
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

    wire [511:0] left  = {1'b0, q[511:1]};   // q[i+1] (boundary q[512] = 0)
    wire [511:0] right = {q[510:0], 1'b0};   // q[i-1] (boundary q[-1]  = 0)

    always @(posedge clk) begin
        if (load)
            q <= data;
        else
            q <= (q ^ right) | (~left & right);
    end

endmodule
