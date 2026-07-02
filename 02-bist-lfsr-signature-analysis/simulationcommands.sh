vlog /uusoc/facility/cad_common/Artisan/GF/cmos65g/aci/sc-adv12/verilog/cmos10sfrvt_a12_neg.v
vlog /home/u1538580/Adv_VLSI/Lab_2/synthesis/chip.v
vlog /home/u1538580/Adv_VLSI/Lab_2/synthesis/results/mult.mapped.v
vlog /home/u1538580/Adv_VLSI/Lab_2/synthesis/results/lfsr16.mapped.v
vlog /home/u1538580/Adv_VLSI/Lab_2/synthesis/results/sa16.mapped.v
vlog chip_tb.v
vopt +acc=npr+/tb. -sdftyp /dut/fn=../synthesis/results/mult.mapped.sdf -sdftyp /dut/mode=../synthesis/results/lfsr16.mapped.sdf -sdftyp /dut/val=../synthesis/results/sa16.mapped.sdf work.tb -o tb_fast >> work.log
	-\grep Error simulation/work.log

setenv SCRIPT_PATH ../scripts
setenv DESIGN_NAME lfsr16
make syn



module multmode (
    input wire clk,
    input wire reset,
    input wire testmode,
    input wire signed [15:0] a_in,   // External input a
    input wire signed [15:0] b_in,   // External input b
    output reg signed [15:0] a_out,  // Output a to the multiplier
    output reg signed [15:0] b_out   // Output b to the multiplier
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

    // Test mode selection logic
    always @(*) begin
        if (testmode) begin
            // In test mode, use pseudo-random inputs
            a_out = rand_a;
            b_out = rand_b;
        end else begin
            // In normal mode, pass external inputs
            a_out = a_in;
            b_out = b_in;
        end
    end

endmodule


module validate (
    input wire clk,
    input wire reset,
    input wire signed [31:0] result,  // Multiplier result
    output reg fail                   // Failure signal
);

    // Internal expected result (for demo purposes, assume all zeros)
    reg signed [31:0] expected_result;

    // Reset and result checking logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            fail <= 0;
            expected_result <= 32'sd0;
        end else begin
            // Compare the result with the expected value
            if (result !== expected_result) begin
                fail <= 1;  // Raise fail signal on mismatch
            end else begin
                fail <= 0;
            end
        end
    end

endmodule

module chip_tb;

    // Clock and reset signals
    reg CLK;
    reg RESET;

    // Test mode control
    reg testmode;

    // Input signals and output result
    reg signed [15:0] A, B;
    wire signed [31:0] RESULT;
    wire fail;

    // File for logging simulation results
    integer outfile;

    // Instantiate the chip design under test
    chip dut (
        .clk(CLK),       
        .reset(RESET),    
        .testmode(testmode),
        .a(A),            
        .b(B),            
        .result(RESULT),  
        .fail(fail)       
    );

    // Generate clock with a 10 ns period (5 ns half-period)
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    // Apply reset and initialize testbench
    initial begin
    
        outfile = $fopen("../test/VerilogResult", "w");

        // Apply reset for 50 ns to stabilize the design
        RESET = 1;
        testmode = 0;  
        A = 0;
        B = 0;
        #50 RESET = 0;  

        // Test normal mode for 10 clock cycles
        $display("Testing normal mode...");
        repeat (10) begin
            @(posedge CLK);
            A = $random % 32768;  // 16-bit signed range
            B = $random % 32768;
            $display("Normal Mode: A = %0d, B = %0d", A, B);
            repeat (4) @(posedge CLK);  
            $fwrite(outfile, "Normal Mode: A = %0d, B = %0d, RESULT = %0d\n", $signed(A), $signed(B), $signed(RESULT));
        end

        // Switch to test mode and run for 10 clock cycles
        $display("Switching to test mode...");
        testmode = 1;
        repeat (10) begin
            @(posedge CLK);
            $display("Test Mode: A = %0d, B = %0d", A, B);
            repeat (4) @(posedge CLK);
            $fwrite(outfile, "Test Mode: A = %0d, B = %0d, RESULT = %0d\n", $signed(A), $signed(B), $signed(RESULT));
        end

        // Close the output file and finish simulation
        $fclose(outfile);
        $display("Simulation completed.");
        $finish;
    end

endmodule


