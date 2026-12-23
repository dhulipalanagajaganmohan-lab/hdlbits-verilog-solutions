module top_module (
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);

    reg [7:0] in_d; // Stores the input from the previous clock cycle

    always @(posedge clk) begin
        in_d  <= in;
        pedge <= in & ~in_d; // 1 when current bit is 1 and previous bit was 0
    end

endmodule
