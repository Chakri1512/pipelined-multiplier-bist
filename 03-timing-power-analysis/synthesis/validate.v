`timescale 1ns / 1ps

module validate (
    input wire clk,
    input wire reset,
    input wire [31:0] result,    // Multiplier result
    output reg fail,             // Failure signal
    output wire [31:0] signature // 32-bit signature
);

    // Two 16-bit Signature Analyzers
    wire [15:0] sig_upper, sig_lower;

    // Signature analyzers
    sa16 sa_upper (
        .clk(clk),
        .reset(reset),
        .in(result[31:16]),
        .out(sig_upper)
    );

    sa16 sa_lower (
        .clk(clk),
        .reset(reset),
        .in(result[15:0]),
        .out(sig_lower)
    );

    assign signature = {sig_upper, sig_lower};

    // BIST counter and done flag
    reg [7:0] bist_counter;
    reg bist_done;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            bist_counter <= 8'd0;
            bist_done <= 0;
            fail <= 0;
        end else begin
            if (!bist_done) begin
                bist_counter <= bist_counter + 1;
                if (bist_counter == 8'd255)
                    bist_done <= 1;
            end

            if (bist_done && signature == 32'd0)
                fail <= 1;
        end
    end

endmodule
