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
    reg [2:0] bit_cnt;      // Counts 0 to 7 (8 data bits)
    reg [7:0] data;         // Shift register for received byte
    reg       odd_reg;      // Tracks odd parity from provided parity module
    wire      parity_rst;   // Reset parity accumulator when not receiving data/parity
    wire      odd;          // Output of the HDLBits-provided parity module

    // Instantiate the parity module provided by HDLBits
    // Reset parity to 0 before starting a new frame (active-high synchronous reset)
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
            IDLE:   next_state = in ? IDLE : DATA;                 // Wait for start bit (0)
            DATA:   next_state = (bit_cnt == 3'd7) ? PARITY : DATA;// Receive 8 data bits
            PARITY: next_state = STOP;                             // Receive 1 parity bit
            STOP:   next_state = in ? (odd_reg ? DONE : IDLE) : ERROR; // Check stop bit & odd parity
            ERROR:  next_state = in ? IDLE : ERROR;                // Wait until line returns idle (1)
            DONE:   next_state = in ? IDLE : DATA;                 // Ready immediately for next start bit
            default: next_state = IDLE;
        endcase
    end

    // 2. State flip-flops, bit counter, shift register, and parity latch (sequential)
    always @(posedge clk) begin
        if (reset) begin
            state   <= IDLE;
            bit_cnt <= 3'd0;
            data    <= 8'd0;
            odd_reg <= 1'b0;
        end else begin
            state <= next_state;

            if (state == DATA) begin
                bit_cnt <= bit_cnt + 3'd1;
                data    <= {in, data[7:1]}; // Shift right (LSB is sent first)
            end else begin
                bit_cnt <= 3'd0;
            end

            // Capture odd parity after the parity bit has been clocked into u_parity
            if (state == STOP)
                odd_reg <= odd;
        end
    end

    // 3. Output logic
    assign done     = (state == DONE);
    assign out_byte = data; // Valid when done is asserted

endmodule
