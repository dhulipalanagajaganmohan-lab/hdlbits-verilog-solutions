module top_module (
    input clk,
    input aresetn,    // Asynchronous active-low reset
    input x,
    output z
);

    parameter IDLE = 2'd0, // Reset state (or saw 0)
              S1   = 2'd1, // Saw "1"
              S10  = 2'd2; // Saw "10"

    reg [1:0] state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            IDLE:    next_state = x ? S1   : IDLE;
            S1:      next_state = x ? S1   : S10;
            S10:     next_state = x ? S1   : IDLE; // Overlapping: trailing '1' starts a new "101"
            default: next_state = IDLE;
        endcase
    end

    // 2. State flip-flops with active-low asynchronous reset (sequential)
    always @(posedge clk or negedge aresetn) begin
        if (!aresetn)
            state <= IDLE;
        else
            state <= next_state;
    end

    // 3. Output logic (Mealy: depends on current state AND current input x)
    assign z = (state == S10) && x;

endmodule
