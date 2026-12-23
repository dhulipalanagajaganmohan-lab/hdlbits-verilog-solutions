module top_module (
    input clk,
    input [2:0] y,
    input x,
    output Y0,
    output z
);

    reg [2:0] next_state;

    // 1. Next-state logic from the same state table as Exams/2014 q3bfsm
    always @(*) begin
        case (y)
            3'b000:  next_state = x ? 3'b001 : 3'b000;
            3'b001:  next_state = x ? 3'b100 : 3'b001;
            3'b010:  next_state = x ? 3'b001 : 3'b010;
            3'b011:  next_state = x ? 3'b010 : 3'b001;
            3'b100:  next_state = x ? 3'b100 : 3'b011;
            default: next_state = 3'b000;
        endcase
    end

    // 2. Output Y[0] (the LSB of the next state)
    assign Y0 = next_state[0];

    // 3. Output z (Moore: depends only on current state y)
    assign z = (y == 3'b011) || (y == 3'b100);

endmodule
