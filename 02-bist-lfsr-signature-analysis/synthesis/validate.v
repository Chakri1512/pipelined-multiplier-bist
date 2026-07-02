module validate (
    input wire clk,
    input wire reset,
    input wire [31:0] result,   // Multiplier result
    output reg fail,            // Failure signal
    output wire [31:0] signature // 32-bit signature
);

    // Two 16-bit Signature Analyzers
    wire [15:0] sig_upper, sig_lower;

    // Instantiate two 16-bit signature analyzers
    sa16 sa_upper (
        .clk(clk),
        .reset(reset),
        .in(result[31:16]),  // Upper 16 bits
        .out(sig_upper)
    );

    sa16 sa_lower (
        .clk(clk),
        .reset(reset),
        .in(result[15:0]),  // Lower 16 bits
        .out(sig_lower)
    );

    // Combine two 16-bit outputs to form a 32-bit signature
    assign signature = {sig_upper, sig_lower};

    // BIST Counter for 256-cycle execution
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
                if (bist_counter == 8'd255) begin
                    bist_done <= 1;
                end
            end

            // Set fail signal based on signature (Modify this if needed)
            if (bist_done && (signature == 32'b0)) begin
                fail <= 1;
            end
        end
    end

endmodule