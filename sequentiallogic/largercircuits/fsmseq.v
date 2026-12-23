module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output start_shifting
);

    parameter IDLE  = 3'd0, // Haven't matched prefix
              S1    = 3'd1, // Saw "1"
              S11   = 3'd2, // Saw "11"
              S110  = 3'd3, // Saw "110"
              FOUND = 3'd4; // Saw "1101" (stay here until reset)

    reg [2:0] state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            IDLE:    next_state = data ? S1    : IDLE;
            S1:      next_state = data ? S11   : IDLE;
            S11:     next_state = data ? S11   : S110;
            S110:    next_state = data ? FOUND : IDLE;
            FOUND:   next_state = FOUND; // Latch permanently until reset
            default: next_state = IDLE;
        endcase
    end

    // 2. State flip-flops with synchronous reset (sequential)
    always @(posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // 3. Output logic (Moore: depends only on current state)
    assign start_shifting = (state == FOUND);

endmodule
