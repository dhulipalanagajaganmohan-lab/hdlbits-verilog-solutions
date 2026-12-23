module top_module (
    input clk,
    input reset,
    output OneHertz,
    output [2:0] c_enable
);

    wire [3:0] q0, q1, q2;

    // Enable signals for the three cascaded BCD (mod-10) counters
    assign c_enable[0] = 1'b1;                           // Ones digit: always enabled
    assign c_enable[1] = (q0 == 4'd9);                   // Tens digit: enabled when ones == 9
    assign c_enable[2] = (q0 == 4'd9) && (q1 == 4'd9);   // Hundreds digit: enabled when tens & ones == 99

    // One-cycle pulse when the counter hits 999 (every 1000 clock cycles)
    assign OneHertz = (q0 == 4'd9) && (q1 == 4'd9) && (q2 == 4'd9);

    bcdcount counter0 (clk, reset, c_enable[0], q0);
    bcdcount counter1 (clk, reset, c_enable[1], q1);
    bcdcount counter2 (clk, reset, c_enable[2], q2);

endmodule
