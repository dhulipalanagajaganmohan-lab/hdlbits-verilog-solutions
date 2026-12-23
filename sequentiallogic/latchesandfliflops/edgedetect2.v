module top_module (
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge
);

    reg [7:0] in_d; // Stores the input from the previous clock cycle

    always @(posedge clk) begin
        in_d    <= in;
        anyedge <= in ^ in_d; // 1 when current bit differs from previous bit
    end

endmodule
