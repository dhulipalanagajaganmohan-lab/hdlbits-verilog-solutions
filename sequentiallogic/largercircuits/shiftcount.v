module top_module (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output reg [3:0] q
);

    always @(posedge clk) begin
        if (shift_ena)
            q <= {q[2:0], data};  // Shift left, new bit enters at LSB (q[0])
        else if (count_ena)
            q <= q - 4'd1;        // Decrement down counter
    end

endmodule
