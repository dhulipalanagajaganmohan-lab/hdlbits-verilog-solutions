module top_module (
    input c,
    input d,
    output [3:0] mux_in
);

    // ab = 00: c | d   (implemented with a 2-to-1 mux: c ? 1'b1 : d)
    assign mux_in[0] = c ? 1'b1 : d;

    // ab = 01: 0
    assign mux_in[1] = 1'b0;

    // ab = 10: ~d      (implemented with a 2-to-1 mux: d ? 1'b0 : 1'b1)
    assign mux_in[2] = d ? 1'b0 : 1'b1;

    // ab = 11: c & d   (implemented with a 2-to-1 mux: c ? d : 1'b0)
    assign mux_in[3] = c ? d : 1'b0;

endmodule
