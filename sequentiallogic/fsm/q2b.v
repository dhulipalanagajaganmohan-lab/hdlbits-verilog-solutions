module top_module (
    input [5:0] y,
    input w,
    output Y1,
    output Y3
);

    // One-hot encoding: y[0]=A, y[1]=B, y[2]=C, y[3]=D, y[4]=E, y[5]=F

    // Y1 is the next-state signal for state B (y[1]).
    // Only state A transitions to B, when w == 1.
    assign Y1 = y[0] & w;

    // Y3 is the next-state signal for state D (y[3]).
    // States B, C, E, and F transition to D, when w == 0.
    assign Y3 = (y[1] | y[2] | y[4] | y[5]) & ~w;

endmodule
