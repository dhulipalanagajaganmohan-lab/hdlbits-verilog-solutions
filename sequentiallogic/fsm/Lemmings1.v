module top_module(
    input clk,
    input areset,    // Freshly brainwashed Lemmings walk left.
    input bump_left,
    input bump_right,
    output walk_left,
    output walk_right
);

    parameter LEFT = 1'b0, RIGHT = 1'b1;
    reg state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            LEFT:  next_state = bump_left  ? RIGHT : LEFT;
            RIGHT: next_state = bump_right ? LEFT  : RIGHT;
            default: next_state = LEFT;
        endcase
    end

    // 2. State flip-flops with asynchronous reset (sequential)
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= LEFT;
        else
            state <= next_state;
    end

    // 3. Output logic (Moore: depends only on current state)
    assign walk_left  = (state == LEFT);
    assign walk_right = (state == RIGHT);

endmodule
