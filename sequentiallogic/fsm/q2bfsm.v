module top_module (
    input clk,
    input resetn,    // Active-low synchronous reset
    input x,
    input y,
    output f,
    output g
);

    parameter A     = 4'd0, // Reset state
              F_ON  = 4'd1, // Assert f = 1 for 1 clock cycle
              X1    = 4'd2, // Wait for first '1' of sequence 1, 0, 1
              X10   = 4'd3, // Saw '1', wait for '0'
              X101  = 4'd4, // Saw '10', wait for '1'
              G1    = 4'd5, // Assert g = 1, check y (cycle 1 of 2)
              G2    = 4'd6, // Assert g = 1, check y (cycle 2 of 2)
              G_YES = 4'd7, // Keep g = 1 permanently (until resetn)
              G_NO  = 4'd8; // Keep g = 0 permanently (until resetn)

    reg [3:0] state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            A:       next_state = F_ON;                // Leave reset state on first clock edge after resetn=1
            F_ON:    next_state = X1;                  // Hold f=1 for exactly 1 cycle
            X1:      next_state = x ? X10  : X1;       // Wait for '1'
            X10:     next_state = x ? X10  : X101;     // Wait for '0' (stay in X10 if '1')
            X101:    next_state = x ? G1   : X1;       // Wait for '1' -> sequence "101" complete
            G1:      next_state = y ? G_YES : G2;      // Cycle 1 monitoring y
            G2:      next_state = y ? G_YES : G_NO;    // Cycle 2 monitoring y
            G_YES:   next_state = G_YES;               // Hold g=1 permanently
            G_NO:    next_state = G_NO;                // Hold g=0 permanently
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
    assign f = (state == F_ON);
    assign g = (state == G1) || (state == G2) || (state == G_YES);

endmodule
