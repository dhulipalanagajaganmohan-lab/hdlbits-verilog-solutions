module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );

    // Internal carry wires between the 100 BCD adder stages
    // carry[0] is the initial cin; carry[100] is the final cout
    wire [100:0] carry;

    assign carry[0] = cin;
    assign cout     = carry[100];

    genvar i;
    generate
        for (i = 0; i < 100; i = i + 1) begin : bcd_chain
            bcd_fadd fadd_inst (
                .a(a[4*i + 3 : 4*i]),
                .b(b[4*i + 3 : 4*i]),
                .cin(carry[i]),
                .cout(carry[i+1]),
                .sum(sum[4*i + 3 : 4*i])
            );
        end
    endgenerate

endmodule
