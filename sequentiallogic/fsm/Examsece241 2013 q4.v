module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output reg fr3,
    output reg fr2,
    output reg fr1,
    output reg dfr
);

    // 6 Moore states capturing both the water level AND whether it was previously higher (dfr)
    parameter A  = 3'd0, // Below s[1] (reset state)           -> fr3=1, fr2=1, fr1=1, dfr=1
              B0 = 3'd1, // Between s[2] & s[1], rising        -> fr3=0, fr2=1, fr1=1, dfr=0
              B1 = 3'd2, // Between s[2] & s[1], falling       -> fr3=0, fr2=1, fr1=1, dfr=1
              C0 = 3'd3, // Between s[3] & s[2], rising        -> fr3=0, fr2=0, fr1=1, dfr=0
              C1 = 3'd4, // Between s[3] & s[2], falling       -> fr3=0, fr2=0, fr1=1, dfr=1
              D  = 3'd5; // Above s[3]                         -> fr3=0, fr2=0, fr1=0, dfr=0

    reg [2:0] state, next_state;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            A:  next_state = s[1] ? B0 : A;
            B0: next_state = s[2] ? C0 : (s[1] ? B0 : A);
            B1: next_state = s[2] ? C0 : (s[1] ? B1 : A);
            C0: next_state = s[3] ? D  : (s[2] ? C0 : B1);
            C1: next_state = s[3] ? D  : (s[2] ? C1 : B1);
            D:  next_state = s[3] ? D  : C1;
            default: next_state = A;
        endcase
    end

    // 2. State flip-flops with synchronous reset (sequential)
    always @(posedge clk) begin
        if (reset)
            state <= A;
        else
            state <= next_state;
    end

    // 3. Output logic (Moore: depends only on current state)
    always @(*) begin
        case (state)
            A:  {fr3, fr2, fr1, dfr} = 4'b1111;
            B0: {fr3, fr2, fr1, dfr} = 4'b0110;
            B1: {fr3, fr2, fr1, dfr} = 4'b0111;
            C0: {fr3, fr2, fr1, dfr} = 4'b0010;
            C1: {fr3, fr2, fr1, dfr} = 4'b0011;
            D:  {fr3, fr2, fr1, dfr} = 4'b0000;
            default: {fr3, fr2, fr1, dfr} = 4'b1111;
        endcase
    end

endmodule
