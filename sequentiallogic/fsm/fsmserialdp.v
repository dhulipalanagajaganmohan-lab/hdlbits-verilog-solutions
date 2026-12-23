module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
);

    parameter IDLE   = 3'd0,
              DATA   = 3'd1,
              PARITY = 3'd2,
              STOP   = 3'd3,
              ERROR  = 3'd4,
              DONE   = 3'd5;

    reg [2:0] state, next_state;
    reg [2:0] bit_cnt;
    reg [7:0] data;
    wire      parity_rst;
    wire      odd;

    // Reset parity module when not inside DATA or PARITY
    assign parity_rst = reset | (state == IDLE) | (state == DONE) | (state == ERROR);

    parity u_parity (
        .clk(clk),
        .reset(parity_rst),
        .in(in),
        .odd(odd)
    );

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            IDLE:    next_state = in ? IDLE : DATA;
            DATA:    next_state = (bit_cnt == 3'd7) ? PARITY : DATA;
            PARITY:  next_state = STOP;
            STOP:    next_state = in ? (odd ? DONE : IDLE) : ERROR;
            ERROR:   next_state = in ? IDLE : ERROR;
            DONE:    next_state = in ? IDLE : DATA;
            default: next_state = IDLE;
        endcase
    end

    // 2. State flip-flops, bit counter, and shift register (sequential)
    always @(posedge clk) begin
        if (reset) begin
            state   <= IDLE;
            bit_cnt <= 3'd0;
            data    <= 8'd0;
        end else begin
            state <= next_state;
            if (state == DATA) begin
                bit_cnt <= bit_cnt + 3'd1;
                data    <= {in, data[7:1]};
            end else begin
                bit_cnt <= 3'd0;
            end
        end
    end

    // 3. Output logic
    assign done     = (state == DONE);
    assign out_byte = data;

endmodule
