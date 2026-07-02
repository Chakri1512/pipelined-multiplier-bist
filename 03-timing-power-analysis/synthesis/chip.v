module chip(a, b, result, testmode, fail, reset, clk);
   input 	        testmode, reset, clk;
   output 	        fail;
   input  signed [15:0] a, b;
   output signed [31:0] result;

   // Internal signals for connecting submodules
   wire signed [15:0] mode_a;   
   wire signed [15:0] mode_b;   
   wire signed [31:0] mult_result;  
   wire [31:0] signature;
   // Instantiate multmode module
   multmode mode (
       .clk(clk),
       .reset(reset),
       .testmode(testmode),
       .a_in(a),
       .b_in(b),
       .a_out(mode_a),
       .b_out(mode_b)
   );

   // Instantiate pipelined multiplier
   mult fn (
       .CLK(clk),
       .RESET(reset),
       .A(mode_a),
       .B(mode_b),
       .RESULT(mult_result)
   );

   // Instantiate validate module (with signature analyzer)
   validate val (
       .clk(clk),
       .reset(reset),
       .result(mult_result),
       .fail(fail),
       .signature(signature)
   );

   // Output the result
   assign result = mult_result;

endmodule 