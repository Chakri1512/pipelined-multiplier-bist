module mult (
    input wire CLK,              // Clock signal
    input wire RESET,            // Active-high synchronous reset
    input wire signed [15:0] A,   // 16-bit signed input a
    input wire signed [15:0] B,   // 16-bit signed input b
    output reg signed [31:0] RESULT  // 32-bit signed output result
);

    // Pipeline registers for intermediate signed values
    reg signed [31:0] stage1_a2;    // a^2
    reg signed [31:0] stage2_ab;    // a * b
    reg signed [31:0] stage3_res;   // (a^2 - a * b)
    reg signed [31:0] stage4_res;   // Final registered result

    always @(posedge CLK) begin
        if (RESET) begin
            // Reset all pipeline registers to zero
            stage1_a2  <= 32'sd0;
            stage2_ab  <= 32'sd0;
            stage3_res <= 32'sd0;
            stage4_res <= 32'sd0;
            RESULT     <= 32'sd0;
        end 
        else begin
            // Stage 1: Compute a squared
            stage1_a2 <= A * A;  
            
            // Stage 2: Compute a * b
            stage2_ab <= A * B;

            // Stage 3: Compute final result (a^2 - a*b)
            stage3_res <= stage1_a2 - stage2_ab;

            // Stage 4: Register the final computed value
            stage4_res <= stage3_res;

            // Output the final result
            RESULT <= stage4_res;
        end
    end

endmodule
