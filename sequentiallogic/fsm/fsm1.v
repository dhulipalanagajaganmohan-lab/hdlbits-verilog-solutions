module top_module(
    input clk,
    input areset,    // Asynchronous reset to state B
    input in,
    output out
);

    parameter A = 1'b0, B = 1'b1;
    reg state, next_state;

    // 1. Next-state logic (combinational)
    always @(*) begin
        case (state)
            A: next_state = in ? A : B;
            B: next_state = in ? B : A;
            default: next_state = B;
        endcase
    end

    // 2. State flip-flops with asynchronous reset (sequential)
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= B;
        else
            state <= next_state;
    end

    // 3. Output logic (Moore: depends only on current state)
    assign out = (state == B);

endmodule
