module top_module (
    input [2:0] SW,      // R (parallel load data)
    input [1:0] KEY,     // KEY[1] = L (load), KEY[0] = clk
    output reg [2:0] LEDR // Q (3-bit LFSR output)
);

    always @(posedge KEY[0]) begin
        if (KEY[1]) begin
            LEDR <= SW;
        end else begin
            LEDR[0] <= LEDR[2];
            LEDR[1] <= LEDR[0];
            LEDR[2] <= LEDR[1] ^ LEDR[2];
        end
    end

endmodule
