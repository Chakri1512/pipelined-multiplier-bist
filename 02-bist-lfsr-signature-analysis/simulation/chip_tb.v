`timescale 1ns / 1ps

module chip_tb;
// Clock and reset signals
reg clk;
reg reset;
reg testmode;
reg signed [15:0] a, b;
wire signed [31:0] result;
wire fail;

// File handling variables
integer infile, outfile;
integer scan_status;
integer golden_a, golden_b, golden_result;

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

// Clock generation - 100MHz
initial begin
clk = 0;
forever #5 clk = ~clk;
end

// Main test sequence
initial begin
// Open output file for logging results
infile = $fopen("../test/GoldenResult", "r");
outfile = $fopen("../test/VerilogResult", "w");

if (infile == 0) begin
$display("ERROR: Cannot open test/GoldenResult file.");
$finish;
end

// Initialize signals
reset = 1;
testmode = 0;
a = 0;
b = 0;

// Hold reset for 20 cycles
repeat(20) @(posedge clk);
@(posedge clk);
#2 reset = 0;
@(posedge clk); // Allow registers to settle after reset

// *Step 1: Run BIST Mode Until Completion*
$display("Running BIST test...");
@(posedge clk);
#2 testmode = 1;

// Allow BIST mode to stabilize
repeat(5) @(posedge clk);

while (!dut.val.bist_done) @(posedge clk);
$display("BIST completed.");

// *Check if BIST Passed*
if (fail) begin
$display("BIST FAILED!");
$fclose(outfile);
$finish;
end else begin
$display("BIST PASSED!");
end

// Switch to normal mode
@(posedge clk);
#2 testmode = 0;

// *Step 2: Read Inputs from GoldenResult and Apply to DUT*
$display("Testing Normal Mode with GoldenResult inputs...");

while (!$feof(infile)) begin
// Read inputs (ignore expected result)
scan_status = $fscanf(infile, "a = %d, b = %d, result = %d\n", golden_a, golden_b, golden_result);
if (scan_status == 3) begin
// Apply new inputs on positive clock edge
@(posedge clk);
a = golden_a;
b = golden_b;
$display("Applying Inputs: a = %0d, b = %0d", a, b);

// *Wait 4 cycles for every result (not just first one!)*
@(posedge clk);

// *Capture & Write the computed result*
$fwrite(outfile, "a = %0d, b = %0d, result = %0d\n", $signed(a), $signed(b), $signed(result));
end else begin
$display("ERROR: Incorrect data format in GoldenResult.");
$finish;
end
end

// Close files and finish simulation
$fclose(infile);
$fclose(outfile);
$display("Simulation completed.");
$finish;
end

endmodule