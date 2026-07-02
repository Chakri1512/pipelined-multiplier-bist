module multmode (
    input wire clk,
    input wire reset,
    input wire testmode,
    input wire signed [15:0] a_in,   // External input a
    input wire signed [15:0] b_in,   // External input b
    output wire signed [15:0] a_out, // Output a to the multiplier
    output wire signed [15:0] b_out  // Output b to the multiplier
);

    // Pseudo-random inputs for test mode (from LFSR)
    wire signed [15:0] rand_a, rand_b;

    // Instantiate LFSR modules for pseudo-random inputs
    lfsr16 lfsr_a (
        .clk(clk),
        .reset(reset),
        .out(rand_a)
    );

    lfsr16 lfsr_b (
        .clk(clk),
        .reset(reset),
        .out(rand_b)
    );

    assign a_out = testmode ? rand_a : a_in;
    assign b_out = testmode ? rand_b : b_in;

endmodule
