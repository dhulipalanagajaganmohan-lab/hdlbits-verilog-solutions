module top_module (
    input clk,
    input resetn,    // Active-low synchronous reset
    input [3:1] r,   // Request signals: r[1] highest priority, r[3] lowest
    output [3:1] g   // Grant signals
);

    parameter A = 2'd0, // Idle (no device granted)
              B = 2'd1, // Grant device 1 (g[1] = 1)
              C = 2'd2, // Grant device 2 (g[2] = 1)
              D = 2'd3; // Grant device 3 (g[3] = 1)

    reg [1:0] state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            A: begin
                if      (r[1]) next_state = B; // Highest priority
                else if (r[2]) next_state = C; // Second priority
                else if (r[3]) next_state = D; // Lowest priority
                else           next_state = A;
            end
            B: next_state = r[1] ? B : A; // Hold grant while r[1] stays 1
            C: next_state = r[2] ? C : A; // Hold grant while r[2] stays 1
            D: next_state = r[3] ? D : A; // Hold grant while r[3] stays 1
            default: next_state = A;
        endcase
    end

    // 2. State flip-flops with active-low synchronous reset (sequential)
    always @(posedge clk) begin
        if (!resetn)
            state <= A;
        else
            state <= next_state;
    end

    // 3. Output logic (Moore: depends only on current state)
    assign g[1] = (state == B);
    assign g[2] = (state == C);
    assign g[3] = (state == D);

endmodule
