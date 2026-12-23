module top_module( 
    input [99:0] in,
    output [98:0] out_both,
    output [99:1] out_any,
    output [99:0] out_different
);

    // Bit i is 1 if both in[i] and its left neighbour in[i+1] are 1
    assign out_both      = in[98:0] & in[99:1];

    // Bit i is 1 if either in[i] or its right neighbour in[i-1] is 1
    assign out_any       = in[99:1] | in[98:0];

    // Bit i is 1 if in[i] differs from its left neighbour (wrapping around for bit 99)
    assign out_different = in ^ {in[0], in[99:1]};

endmodule
