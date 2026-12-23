module top_module (
    input clk,
    input reset,   // Synchronous reset
    input s,
    input w,
    output reg z
);

    parameter A = 1'b0,
              B = 1'b1;

    reg       state, next_state;
    reg [1:0] cnt;    // Tracks cycle 0, 1, 2 of the 3-cycle window
    reg [1:0] w_cnt;  // Counts how many times w == 1 in the current window

    // 1. State transition logic
    always @(*) begin
        case (state)
            A: next_state = s ? B : A;
            B: next_state = B;
            default: next_state = A;
        endcase
    end

    // 2. State, counters, and registered output z
    always @(posedge clk) begin
        if (reset) begin
            state <= A;
            cnt   <= 2'd0;
            w_cnt <= 2'd0;
            z     <= 1'b0;
        end else begin
            state <= next_state;

            if (state == B) begin
                if (cnt == 2'd2) begin
                    // End of 3-cycle window: evaluate total (w_cnt + current w)
                    z     <= ((w_cnt + w) == 2'd2);
                    cnt   <= 2'd0;
                    w_cnt <= 2'd0;
                end else begin
                    z     <= 1'b0;
                    cnt   <= cnt + 2'd1;
                    w_cnt <= w_cnt + w;
                end
            end else begin
                z     <= 1'b0;
                cnt   <= 2'd0;
                w_cnt <= 2'd0;
            end
        end
    end

endmodule
