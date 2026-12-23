module top_module (
    input clk,
    input areset,   // Asynchronous active-high reset
    input x,
    output z
);

    parameter COPY0 = 2'd0, // Before first '1' (output 0)
              INV1  = 2'd1, // First '1', or inverted '0' (output 1)
              INV0  = 2'd2; // Inverted '1' (output 0)

    reg [1:0] state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            COPY0:   next_state = x ? INV1 : COPY0; // Pass 0s unchanged until the first '1'
            INV1:    next_state = x ? INV0 : INV1;  // After first '1', invert every incoming bit
            INV0:    next_state = x ? INV0 : INV1;
            default: next_state = COPY0;
        endcase
    end

    // 2. State flip-flops with active-high asynchronous reset (sequential)
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= COPY0;
        else
            state <= next_state;
    end

    // 3. Output logic (Moore: depends only on current state)
    assign z = (state == INV1);

endmodule
