// Synchronous reset 16-bit signature analyzer using an LFSR
// Uses a 2,6,9,15 tap LFSR as the basis of the signature circuit.
module sa16 (
    input wire clk, 
    input wire reset, 
    input wire [15:0] in,  // Input data
    output reg [15:0] out  // Output signature
);

    reg [15:0] lfsr, lfsr_next;  // Temporary register to store next state

    always @(*) begin
        // Compute next LFSR state **before** updating lfsr
        lfsr_next[0]  = in[0]  ^ lfsr[15];
        lfsr_next[1]  = in[1]  ^ lfsr[0];
        lfsr_next[2]  = in[2]  ^ lfsr[1];
        lfsr_next[3]  = in[3]  ^ lfsr[2]  ^ lfsr[15];
        lfsr_next[4]  = in[4]  ^ lfsr[3];
        lfsr_next[5]  = in[5]  ^ lfsr[4];
        lfsr_next[6]  = in[6]  ^ lfsr[5];
        lfsr_next[7]  = in[7]  ^ lfsr[6]  ^ lfsr[15];
        lfsr_next[8]  = in[8]  ^ lfsr[7];
        lfsr_next[9]  = in[9]  ^ lfsr[8];
        lfsr_next[10] = in[10] ^ lfsr[9]  ^ lfsr[15];
        lfsr_next[11] = in[11] ^ lfsr[10];
        lfsr_next[12] = in[12] ^ lfsr[11];
        lfsr_next[13] = in[13] ^ lfsr[12];
        lfsr_next[14] = in[14] ^ lfsr[13];
        lfsr_next[15] = in[15] ^ lfsr[14];
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            lfsr <= 16'b1111_1111_1111_1111; // Reset to all 1s
			out  <= 16'b1111_1111_1111_1111;
        end else begin
            lfsr <= lfsr_next;  // Update the LFSR from next state
			out  <= lfsr_next;
        end
    end


endmodule
