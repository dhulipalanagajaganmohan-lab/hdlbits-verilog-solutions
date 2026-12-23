module top_module (
    input [3:1] y,
    input w,
    output Y2
);

    reg [3:1] next_state;

    // Next-state logic from the Exams/m2014 q6 state diagram
    always @(*) begin
        case (y)
            3'b000:  next_state = w ? 3'b000 : 3'b001; // A
            3'b001:  next_state = w ? 3'b011 : 3'b010; // B
            3'b010:  next_state = w ? 3'b011 : 3'b100; // C
            3'b011:  next_state = w ? 3'b000 : 3'b101; // D
            3'b100:  next_state = w ? 3'b011 : 3'b100; // E
            3'b101:  next_state = w ? 3'b011 : 3'b010; // F
            default: next_state = 3'b000;
        endcase
    end

    // Output Y[2] (middle bit of next_state[3:1])
    assign Y2 = next_state[2];

endmodule
