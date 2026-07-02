`timescale 1ns / 1ps

module chip_tb;

    reg clk;
    reg reset;
    reg testmode;
    reg signed [15:0] a, b;
    wire signed [31:0] result;
    wire fail;
    wire [31:0] signature;

    integer sig_file;
    integer cycle;

    // Instantiate the DUT
    chip dut (
        .clk(clk),
        .reset(reset),
        .testmode(testmode),
        .a(a),
        .b(b),
        .result(result),
        .fail(fail)
    );

    // Tap into the internal signature from validate.v
    assign signature = dut.val.signature;

    // Clock generation (100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        // Open signature file
        sig_file = $fopen("BIST_Signatures.txt", "w");
        if (!sig_file) begin
            $display("ERROR: Could not open BIST_Signatures.txt for writing.");
            $finish;
        end

        // Initialize
        reset = 1;
        testmode = 0;
        a = 0;
        b = 0;

        // Hold reset
        repeat(20) @(posedge clk);
        reset = 0;

        // Enter BIST mode
        @(posedge clk);
        testmode = 1;

        // Capture 256 signature values
        cycle = 0;
        while (cycle < 256) begin
            @(posedge clk);
            $fwrite(sig_file, "Cycle %0d: Signature = %h\n", cycle, signature);
            $display("Cycle %0d: Signature = %h", cycle, signature);
            cycle = cycle + 1;
        end

        $fclose(sig_file);
        $display("Signature capture complete. File written.");
        $finish;
    end

endmodule