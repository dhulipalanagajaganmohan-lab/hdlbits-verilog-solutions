module top_module(
    input clk,
    input areset,    // Asynchronous reset to OFF
    input j,
    input k,
    output out
);

    parameter OFF = 1'b0, ON = 1'b1;
    reg state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            OFF: next_state = j ? ON  : OFF;
            ON:  next_state = k ? OFF : ON;
            default: next_state = OFF;
        endcase
    end

    // 2. State flip-flops with asynchronous reset (sequential)
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= OFF;
        else
            state <= next_state;
    end

    // 3. Output logic (Moore: depends only on current state)
    assign out = (state == ON);

endmodule
