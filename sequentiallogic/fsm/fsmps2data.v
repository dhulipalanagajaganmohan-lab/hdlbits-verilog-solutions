module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output [23:0] out_bytes,
    output done
);

    parameter BYTE1 = 2'd0,
              BYTE2 = 2'd1,
              BYTE3 = 2'd2,
              DONE  = 2'd3;

    reg [1:0]  state, next_state;
    reg [23:0] data;

    // 1. FSM from Fsm ps2 (next-state logic)
    always @(*) begin
        case (state)
            BYTE1: next_state = in[3] ? BYTE2 : BYTE1;
            BYTE2: next_state = BYTE3;
            BYTE3: next_state = DONE;
            DONE:  next_state = in[3] ? BYTE2 : BYTE1;
            default: next_state = BYTE1;
        endcase
    end

    // 2. State flip-flops (sequential)
    always @(posedge clk) begin
        if (reset)
            state <= BYTE1;
        else
            state <= next_state;
    end

    // 3. Output logic
    assign done = (state == DONE);

    // 4. Datapath: 24-bit shift register capturing the last 3 bytes
    always @(posedge clk) begin
        if (reset)
            data <= 24'd0;
        else
            data <= {data[15:0], in};
    end

    // out_bytes is valid whenever done is asserted
    assign out_bytes = data;

endmodule
