module top_module(
    input clk,
    input reset,    // Synchronous reset
    input in,
    output disc,
    output flag,
    output err
);

    parameter NONE  = 4'd0,  // Saw 0 (reset state)
              ONE   = 4'd1,  // 1 consecutive 1
              TWO   = 4'd2,  // 2 consecutive 1s
              THREE = 4'd3,  // 3 consecutive 1s
              FOUR  = 4'd4,  // 4 consecutive 1s
              FIVE  = 4'd5,  // 5 consecutive 1s
              SIX   = 4'd6,  // 6 consecutive 1s
              ERR   = 4'd7,  // 7 or more consecutive 1s
              DISC  = 4'd8,  // 0111110  -> discard bit
              FLAG  = 4'd9;  // 01111110 -> frame flag

    reg [3:0] state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            NONE:    next_state = in ? ONE   : NONE;
            ONE:     next_state = in ? TWO   : NONE;
            TWO:     next_state = in ? THREE : NONE;
            THREE:   next_state = in ? FOUR  : NONE;
            FOUR:    next_state = in ? FIVE  : NONE;
            FIVE:    next_state = in ? SIX   : DISC;
            SIX:     next_state = in ? ERR   : FLAG;
            ERR:     next_state = in ? ERR   : NONE;
            DISC:    next_state = in ? ONE   : NONE;
            FLAG:    next_state = in ? ONE   : NONE;
            default: next_state = NONE;
        endcase
    end

    // 2. State flip-flops with synchronous reset (sequential)
    always @(posedge clk) begin
        if (reset)
            state <= NONE;
        else
            state <= next_state;
    end

    // 3. Output logic (Moore: depends only on current state)
    assign disc = (state == DISC);
    assign flag = (state == FLAG);
    assign err  = (state == ERR);

endmodule
