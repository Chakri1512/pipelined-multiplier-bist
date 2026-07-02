module lfsr16 (
    input wire clk,
    input wire reset,
    output reg [15:0] out  // Output LFSR value
);

    reg [15:0] shift_reg;

    always @(posedge clk or posedge reset) begin
        if (reset) 
            shift_reg <= 16'b1010101010101010;  // Nonzero initial state
        else
            shift_reg <= {shift_reg[14:0], shift_reg[15] ^ shift_reg[13]}; // Shift & XOR feedback
    end

    always @(posedge clk) begin
        out <= shift_reg;  //Ensures LFSR updates every cycle
    end

endmodule
