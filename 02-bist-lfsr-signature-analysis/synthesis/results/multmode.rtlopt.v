/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : S-2021.06-SP5
// Date      : Sun Feb 23 23:50:09 2025
/////////////////////////////////////////////////////////////


module lfsr16 ( clk, reset, out );
  output [15:0] out;
  input clk, reset;
  wire   N0;
  wire   [15:0] shift_reg;

  \**SEQGEN**  \shift_reg_reg[15]  ( .clear(1'b0), .preset(reset), 
        .next_state(shift_reg[14]), .clocked_on(clk), .data_in(1'b0), .enable(
        1'b0), .Q(shift_reg[15]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[14]  ( .clear(reset), .preset(1'b0), 
        .next_state(shift_reg[13]), .clocked_on(clk), .data_in(1'b0), .enable(
        1'b0), .Q(shift_reg[14]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[13]  ( .clear(1'b0), .preset(reset), 
        .next_state(shift_reg[12]), .clocked_on(clk), .data_in(1'b0), .enable(
        1'b0), .Q(shift_reg[13]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[12]  ( .clear(reset), .preset(1'b0), 
        .next_state(shift_reg[11]), .clocked_on(clk), .data_in(1'b0), .enable(
        1'b0), .Q(shift_reg[12]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[11]  ( .clear(1'b0), .preset(reset), 
        .next_state(shift_reg[10]), .clocked_on(clk), .data_in(1'b0), .enable(
        1'b0), .Q(shift_reg[11]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[10]  ( .clear(reset), .preset(1'b0), 
        .next_state(shift_reg[9]), .clocked_on(clk), .data_in(1'b0), .enable(
        1'b0), .Q(shift_reg[10]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[9]  ( .clear(1'b0), .preset(reset), .next_state(
        shift_reg[8]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[9]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[8]  ( .clear(reset), .preset(1'b0), .next_state(
        shift_reg[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[8]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[7]  ( .clear(1'b0), .preset(reset), .next_state(
        shift_reg[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[7]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[6]  ( .clear(reset), .preset(1'b0), .next_state(
        shift_reg[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[6]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[5]  ( .clear(1'b0), .preset(reset), .next_state(
        shift_reg[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[5]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[4]  ( .clear(reset), .preset(1'b0), .next_state(
        shift_reg[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[4]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[3]  ( .clear(1'b0), .preset(reset), .next_state(
        shift_reg[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[2]  ( .clear(reset), .preset(1'b0), .next_state(
        shift_reg[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[1]  ( .clear(1'b0), .preset(reset), .next_state(
        shift_reg[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        shift_reg[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \shift_reg_reg[0]  ( .clear(reset), .preset(1'b0), .next_state(
        N0), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(shift_reg[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[15]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[15]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[15]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[14]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[14]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[14]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[13]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[13]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[13]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[12]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[12]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[12]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[11]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[11]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[11]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[10]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[10]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[10]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[9]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[9]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[9]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[8]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[8]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[8]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[7]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[6]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[5]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[4]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        shift_reg[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  GTECH_XOR2 C45 ( .A(shift_reg[15]), .B(shift_reg[13]), .Z(N0) );
endmodule


module multmode ( clk, reset, testmode, a_in, b_in, a_out, b_out );
  input [15:0] a_in;
  input [15:0] b_in;
  output [15:0] a_out;
  output [15:0] b_out;
  input clk, reset, testmode;
  wire   N0, N1, N2;
  wire   [15:0] rand_a;
  wire   [15:0] rand_b;

  lfsr16 lfsr_a ( .clk(clk), .reset(reset), .out(rand_a) );
  lfsr16 lfsr_b ( .clk(clk), .reset(reset), .out(rand_b) );
  SELECT_OP C47 ( .DATA1(rand_a), .DATA2(a_in), .CONTROL1(N0), .CONTROL2(N1), 
        .Z(a_out) );
  GTECH_BUF B_0 ( .A(testmode), .Z(N0) );
  GTECH_BUF B_1 ( .A(N2), .Z(N1) );
  SELECT_OP C48 ( .DATA1(rand_b), .DATA2(b_in), .CONTROL1(N0), .CONTROL2(N1), 
        .Z(b_out) );
  GTECH_NOT I_0 ( .A(testmode), .Z(N2) );
endmodule

