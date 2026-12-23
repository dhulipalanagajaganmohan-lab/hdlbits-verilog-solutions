module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
);

    parameter IDLE  = 3'd0,
              DATA  = 3'd1,
              STOP  = 3'd2,
              ERROR = 3'd3,
              DONE  = 3'd4;

    reg [2:0] state, next_state;
    reg [2:0] bit_cnt;   // Counts 0 to 7 (8 data bits)
    reg [7:0] data;      // Shift register to hold the received byte

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            IDLE:    next_state = in ? IDLE : DATA;                 // Wait for start bit (0)
            DATA:    next_state = (bit_cnt == 3'd7) ? STOP : DATA;  // Receive 8 data bits
            STOP:    next_state = in ? DONE : ERROR;                // Verify stop bit (1)
            ERROR:   next_state = in ? IDLE : ERROR;                // Wait until line returns idle (1)
            DONE:    next_state = in ? IDLE : DATA;                 // Ready immediately for next start bit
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
                data    <= {in, data[7:1]}; // Shift right (LSB is sent first)
            end else begin
                bit_cnt <= 3'd0;
            end
        end
    end

    // 3. Output logic
    assign done     = (state == DONE);
    assign out_byte = data; // Valid when done is asserted

endmodule
