module top_module (
    input clk,
    input areset,   // Asynchronous active-high reset
    input x,
    output z
);

    // One-hot encoding: A = 2'b01 (state[0]), B = 2'b10 (state[1])
    parameter A = 2'b01, // Haven't seen a '1' yet -> pass x through unchanged
              B = 2'b10; // Already saw a '1'    -> invert x

    reg [1:0] state, next_state;

    // 1. State transition logic (combinational, one-hot)
    always @(*) begin
        case (state)
            A:       next_state = x ? B : A;
            B:       next_state = B;
            default: next_state = A;
        endcase
    end

    // 2. State flip-flops with active-high asynchronous reset (sequential)
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= A;
        else
            state <= next_state;
    end

    // 3. Output logic (Mealy: depends on current state AND current input x)
    assign z = (state == A) ? x : ~x;

endmodule
