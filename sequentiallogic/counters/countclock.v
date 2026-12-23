module top_module(
    input clk,
    input reset,
    input ena,
    output reg pm,
    output reg [7:0] hh,
    output reg [7:0] mm,
    output reg [7:0] ss
);

    // Seconds counter: 00 to 59 (BCD)
    always @(posedge clk) begin
        if (reset) begin
            ss <= 8'h00;
        end else if (ena) begin
            if (ss == 8'h59)
                ss <= 8'h00;
            else if (ss[3:0] == 4'd9)
                ss <= {ss[7:4] + 4'd1, 4'd0};
            else
                ss <= ss + 8'd1;
        end
    end

    // Minutes counter: 00 to 59 (BCD)
    always @(posedge clk) begin
        if (reset) begin
            mm <= 8'h00;
        end else if (ena && (ss == 8'h59)) begin
            if (mm == 8'h59)
                mm <= 8'h00;
            else if (mm[3:0] == 4'd9)
                mm <= {mm[7:4] + 4'd1, 4'd0};
            else
                mm <= mm + 8'd1;
        end
    end

    // Hours counter: 12 -> 01 -> ... -> 11 -> 12 (BCD)
    always @(posedge clk) begin
        if (reset) begin
            hh <= 8'h12;
        end else if (ena && (ss == 8'h59) && (mm == 8'h59)) begin
            if (hh == 8'h12)
                hh <= 8'h01;
            else if (hh == 8'h09)
                hh <= 8'h10;
            else
                hh <= hh + 8'd1;
        end
    end

    // AM/PM indicator: toggles only when transitioning from 11:59:59 to 12:00:00
    always @(posedge clk) begin
        if (reset) begin
            pm <= 1'b0;
        end else if (ena && (ss == 8'h59) && (mm == 8'h59) && (hh == 8'h11)) begin
            pm <= ~pm;
        end
    end

endmodule
