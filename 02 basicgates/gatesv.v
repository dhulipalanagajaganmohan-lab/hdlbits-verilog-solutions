module top_module( 
    input [3:0] in,
    output [2:0] out_both,
    output [3:1] out_any,
    output [3:0] out_different
);

    // Bit i is 1 if both in[i] and its left neighbour in[i+1] are 1
    assign out_both      = in[2:0] & in[3:1];

    // Bit i is 1 if either in[i] or its right neighbour in[i-1] is 1
    assign out_any       = in[3:1] | in[2:0];

    // Bit i is 1 if in[i] differs from its left neighbour (wrapping around for bit 3)
    assign out_different = in ^ {in[0], in[3:1]};

endmodule
