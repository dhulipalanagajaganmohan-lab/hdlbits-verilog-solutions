module top_module(
    input clk,
    input load,
    input [255:0] data,
    output reg [255:0] q
);

    reg [255:0] next_q;
    integer r, c;
    integer r_up, r_dn, c_lt, c_rt;
    integer neighbors;

    // Combinational next-state logic for the 16x16 toroidal grid
    always @(*) begin
        for (r = 0; r < 16; r = r + 1) begin
            // Toroidal row wrapping: 0 <-> 15
            r_up = (r == 15) ? 0  : r + 1;
            r_dn = (r == 0)  ? 15 : r - 1;

            for (c = 0; c < 16; c = c + 1) begin
                // Toroidal column wrapping: 0 <-> 15
                c_lt = (c == 15) ? 0  : c + 1;
                c_rt = (c == 0)  ? 15 : c - 1;

                // Count the 8 surrounding live neighbors
                neighbors =
                    q[r_up * 16 + c_lt] + q[r_up * 16 + c] + q[r_up * 16 + c_rt] +
                    q[r    * 16 + c_lt]                    + q[r    * 16 + c_rt] +
                    q[r_dn * 16 + c_lt] + q[r_dn * 16 + c] + q[r_dn * 16 + c_rt];

                // Apply Conway's rules
                case (neighbors)
                    2:       next_q[r * 16 + c] = q[r * 16 + c]; // 2 neighbors: stay the same
                    3:       next_q[r * 16 + c] = 1'b1;          // 3 neighbors: always alive
                    default: next_q[r * 16 + c] = 1'b0;          // 0-1 or 4+ neighbors: dead
                endcase
            end
        end
    end

    // Synchronous state update
    always @(posedge clk) begin
        if (load)
            q <= data;
        else
            q <= next_q;
    end

endmodule
