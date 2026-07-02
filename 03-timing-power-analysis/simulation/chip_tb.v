`timescale 1ns / 1ps
module chip_tb;
    // Timing variables for VCD energy calculations
    real      vcdstart      = 0.0;
    real      vcdend        = 0.0;
    real      clk_period    = 10.0;  // 10ns (100MHz)
    integer   vector_count  = 0;

    reg clk;
    reg reset;
    reg testmode;
    reg signed [15:0] a, b;
    wire signed [31:0] result;
    wire fail;
    wire [31:0] signature;
    integer sig_file;
    integer cycle;
    
    // Golden model comparison variables
    integer goldeninfile, verilogfile;
    integer read_count, error_count;
    reg signed [31:0] expected_result;
    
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
        error_count = 0;
        
        // Hold reset
        repeat(20) @(posedge clk);
        reset = 0;
        
        // === BIST MODE TESTING ===
        $display("Running BIST test...");
        @(posedge clk);
        testmode = 1;
        
        // Capture 256 signature values
        cycle = 0;
        while (cycle < 256) begin
            @(posedge clk);
            $fwrite(sig_file, "Cycle %0d: Signature = %h\n", cycle, signature);
            cycle = cycle + 1;
        end
        
        $fclose(sig_file);
        $display("BIST completed.");
        
        // Check if BIST passed
        if (!fail)
            $display("BIST PASSED!");
        else
            $display("BIST FAILED!");
        
        // === NORMAL MODE TESTING FOR GOLDEN MODEL COMPARISON ===
        $display("Testing Normal Mode with GoldenResult inputs...");
        
        // Switch to normal mode for golden model test
        testmode = 0;
        reset = 1;
        repeat(5) @(posedge clk);
        reset = 0;
        repeat(5) @(posedge clk);
        
        // Start VCD recording for golden model test - added for Lab 3 power analysis
        $dumpfile("mult.vcd");
        $dumpvars(0, dut.fn); // Only record the multiplier module
        $dumpon;
        vcdstart = $realtime;
        
        // Attempt to open the GoldenResult file - try verification folder path first
        goldeninfile = $fopen("../verification/GoldenResult", "r");
        if (!goldeninfile) begin
            goldeninfile = $fopen("verification/GoldenResult", "r");
            if (!goldeninfile) begin
                goldeninfile = $fopen("/home/u1538580/Adv_VLSI/Lab_3/verification/GoldenResult", "r");
                if (!goldeninfile) begin
                    $display("ERROR: Could not open GoldenResult file in verification folder.");
                    $finish;
                end
            end
        end
        
        // Open file for VerilogResult - Write to the verification folder
        verilogfile = $fopen("../verification/VerilogResult", "w");
        if (!verilogfile) begin
            verilogfile = $fopen("verification/VerilogResult", "w");
            if (!verilogfile) begin
                verilogfile = $fopen("/home/u1538580/Adv_VLSI/Lab_3/verification/VerilogResult", "w");
                if (!verilogfile) begin
                    $display("ERROR: Could not open VerilogResult file for writing in verification folder.");
                    $fclose(goldeninfile);
                    $finish;
                end
            end
        end
        
        // Process the GoldenResult file
        while (!$feof(goldeninfile)) begin
            // Read test vector
            read_count = $fscanf(goldeninfile, "a = %d, b = %d, result = %d", a, b, expected_result);
            
            if (read_count != 3) begin
                if (!$feof(goldeninfile)) begin
                    $display("Warning: Incorrect format in GoldenResult");
                    // Skip to next line
                    read_count = $fscanf(goldeninfile, "%*[^\n]\n");
                end
            end else begin
                // Display the inputs being applied
                $display("Applying Inputs: a = %d, b = %d", a, b);
                vector_count = vector_count + 1;
                
                // Apply inputs
                @(posedge clk);
                
                // Allow time for result to propagate through pipeline
                repeat(4) @(posedge clk);
                
                // Record result
                $fwrite(verilogfile, "a = %d, b = %d, result = %d\n", a, b, result);
            end
        end
        
        // End VCD recording
        vcdend = $realtime;
        $dumpoff;
        $dumpflush;
        
        // Report VCD timing information for energy calculations
        $display("-I- FULL VCD run time: %.3f ns", vcdend - vcdstart);
        $display("-I- Total vectors processed: %d", vector_count);
        if (vector_count > 0) begin
            $display("-I- Average clock cycles per vector: %.3f", 
                     (vcdend - vcdstart) / (clk_period * vector_count));
        end
        
        $display("Simulation completed.");
        
        // Close files
        $fclose(goldeninfile);
        $fclose(verilogfile);
        
        $finish;
    end
endmodule