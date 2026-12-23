// synthesis verilog_input_version verilog_2001
module top_module(
    input a,
    input b,
    input sel_b1,
    input sel_b2,
    output wire out_assign,
    output reg out_always
); 

    // Using continuous assignment (ternary operator)
    assign out_assign = (sel_b1 & sel_b2) ? b : a;

    // Using combinational always block (if-else statement)
    always @(*) begin
        if (sel_b1 & sel_b2) begin
            out_always = b;
        end
        else begin
            out_always = a;
        end
    end

endmodule
