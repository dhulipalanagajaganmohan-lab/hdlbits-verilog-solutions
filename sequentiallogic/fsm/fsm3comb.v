module top_module(
    input in,
    input [1:0] state,
    output [1:0] next_state,
    output out
);

    parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

    // 1. State transition logic (combinational)
    always @(*) begin
        case (state)
            A: next_state = in ? B : A;
            B: next_state = in ? B : C;
            C: next_state = in ? D : A;
            D: next_state = in ? B : C;
            default: next_state = A;
        endcase
    end

    // 2. Output logic (Moore: depends only on current state)
    assign out = (state == D);

endmodule
