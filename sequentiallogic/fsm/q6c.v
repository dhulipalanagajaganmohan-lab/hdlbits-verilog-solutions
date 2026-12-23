module top_module (
    input [6:1] y,
    input w,
    output Y2,
    output Y4
);

    // One-hot encoding: y[1]=A, y[2]=B, y[3]=C, y[4]=D, y[5]=E, y[6]=F

    // Y2 is the next-state signal for state B (y[2]).
    // Only state A transitions to B, when w == 0.
    assign Y2 = y[1] & ~w;

    // Y4 is the next-state signal for state D (y[4]).
    // States B, C, E, and F transition to D, when w == 1.
    assign Y4 = (y[2] | y[3] | y[5] | y[6]) & w;

endmodule
