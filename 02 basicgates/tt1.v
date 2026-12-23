module top_module( 
    input x3,
    input x2,
    input x1,  // three inputs
    output f   // one output
);

    // Sum-of-Products (SOP) form directly from the truth table rows where f = 1
    assign f = (~x3 & x2 & ~x1) |  // Row 2: 010
               (~x3 & x2 &  x1) |  // Row 3: 011
               ( x3 & ~x2 & x1) |  // Row 5: 101
               ( x3 &  x2 & x1);   // Row 7: 111

endmodule
