/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : S-2021.06-SP5
// Date      : Sat May 10 16:33:01 2025
/////////////////////////////////////////////////////////////


module sa16 ( clk, reset, in, out );
  input [15:0] in;
  output [15:0] out;
  input clk, reset;
  wire   N0, N1, N2;
  wire   [15:0] lfsr;
  wire   [15:0] lfsr_next;

  \**SEQGEN**  \out_reg[15]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[15]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[15]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[14]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[14]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[14]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[13]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[13]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[13]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[12]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[12]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[12]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[11]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[11]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[11]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[10]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[10]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[10]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[9]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[9]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[9]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[8]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[8]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[8]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[7]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[7]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[6]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[6]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[5]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[5]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[4]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[4]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[3]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[2]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[1]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \out_reg[0]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        out[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[15]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[15]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[15]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[14]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[14]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[14]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[13]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[13]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[13]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[12]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[12]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[12]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[11]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[11]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[11]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[10]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[10]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[10]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[9]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[9]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[9]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[8]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[8]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[8]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[7]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[7]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[7]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[6]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[6]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[6]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[5]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[5]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[5]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[4]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[4]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[4]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[3]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[3]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[2]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[2]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[1]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[1]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \lfsr_reg[0]  ( .clear(1'b0), .preset(reset), .next_state(
        lfsr_next[0]), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        lfsr[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  GTECH_XOR2 C92 ( .A(in[0]), .B(lfsr[15]), .Z(lfsr_next[0]) );
  GTECH_XOR2 C93 ( .A(in[1]), .B(lfsr[0]), .Z(lfsr_next[1]) );
  GTECH_XOR2 C94 ( .A(in[2]), .B(lfsr[1]), .Z(lfsr_next[2]) );
  GTECH_XOR2 C95 ( .A(N0), .B(lfsr[15]), .Z(lfsr_next[3]) );
  GTECH_XOR2 C96 ( .A(in[3]), .B(lfsr[2]), .Z(N0) );
  GTECH_XOR2 C97 ( .A(in[4]), .B(lfsr[3]), .Z(lfsr_next[4]) );
  GTECH_XOR2 C98 ( .A(in[5]), .B(lfsr[4]), .Z(lfsr_next[5]) );
  GTECH_XOR2 C99 ( .A(in[6]), .B(lfsr[5]), .Z(lfsr_next[6]) );
  GTECH_XOR2 C100 ( .A(N1), .B(lfsr[15]), .Z(lfsr_next[7]) );
  GTECH_XOR2 C101 ( .A(in[7]), .B(lfsr[6]), .Z(N1) );
  GTECH_XOR2 C102 ( .A(in[8]), .B(lfsr[7]), .Z(lfsr_next[8]) );
  GTECH_XOR2 C103 ( .A(in[9]), .B(lfsr[8]), .Z(lfsr_next[9]) );
  GTECH_XOR2 C104 ( .A(N2), .B(lfsr[15]), .Z(lfsr_next[10]) );
  GTECH_XOR2 C105 ( .A(in[10]), .B(lfsr[9]), .Z(N2) );
  GTECH_XOR2 C106 ( .A(in[11]), .B(lfsr[10]), .Z(lfsr_next[11]) );
  GTECH_XOR2 C107 ( .A(in[12]), .B(lfsr[11]), .Z(lfsr_next[12]) );
  GTECH_XOR2 C108 ( .A(in[13]), .B(lfsr[12]), .Z(lfsr_next[13]) );
  GTECH_XOR2 C109 ( .A(in[14]), .B(lfsr[13]), .Z(lfsr_next[14]) );
  GTECH_XOR2 C110 ( .A(in[15]), .B(lfsr[14]), .Z(lfsr_next[15]) );
endmodule


module validate ( clk, reset, result, fail, signature );
  input [31:0] result;
  output [31:0] signature;
  input clk, reset;
  output fail;
  wire   N0, N1, bist_done, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13,
         N14, N15, N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27,
         N28, N29, N30, N31, N32, N33, N34, N35, N36, N37, N38, N39, N40, N41,
         N42, N43, N44, N45, N46, N47, N48, N49, N50, N51, N52, N53;
  wire   [7:0] bist_counter;

  sa16 sa_upper ( .clk(clk), .reset(reset), .in(result[31:16]), .out(
        signature[31:16]) );
  sa16 sa_lower ( .clk(clk), .reset(reset), .in(result[15:0]), .out(
        signature[15:0]) );
  \**SEQGEN**  \bist_counter_reg[7]  ( .clear(reset), .preset(1'b0), 
        .next_state(N12), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        bist_counter[7]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N4) );
  \**SEQGEN**  \bist_counter_reg[6]  ( .clear(reset), .preset(1'b0), 
        .next_state(N11), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        bist_counter[6]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N4) );
  \**SEQGEN**  \bist_counter_reg[5]  ( .clear(reset), .preset(1'b0), 
        .next_state(N10), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        bist_counter[5]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N4) );
  \**SEQGEN**  \bist_counter_reg[4]  ( .clear(reset), .preset(1'b0), 
        .next_state(N9), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        bist_counter[4]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N4) );
  \**SEQGEN**  \bist_counter_reg[3]  ( .clear(reset), .preset(1'b0), 
        .next_state(N8), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        bist_counter[3]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N4) );
  \**SEQGEN**  \bist_counter_reg[2]  ( .clear(reset), .preset(1'b0), 
        .next_state(N7), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        bist_counter[2]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N4) );
  \**SEQGEN**  \bist_counter_reg[1]  ( .clear(reset), .preset(1'b0), 
        .next_state(N6), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        bist_counter[1]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N4) );
  \**SEQGEN**  \bist_counter_reg[0]  ( .clear(reset), .preset(1'b0), 
        .next_state(N5), .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(
        bist_counter[0]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(N4) );
  \**SEQGEN**  bist_done_reg ( .clear(reset), .preset(1'b0), .next_state(1'b1), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(bist_done), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N13) );
  \**SEQGEN**  fail_reg ( .clear(reset), .preset(1'b0), .next_state(1'b1), 
        .clocked_on(clk), .data_in(1'b0), .enable(1'b0), .Q(fail), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(N14) );
  GTECH_OR2 C88 ( .A(signature[30]), .B(signature[31]), .Z(N15) );
  GTECH_OR2 C89 ( .A(signature[29]), .B(N15), .Z(N16) );
  GTECH_OR2 C90 ( .A(signature[28]), .B(N16), .Z(N17) );
  GTECH_OR2 C91 ( .A(signature[27]), .B(N17), .Z(N18) );
  GTECH_OR2 C92 ( .A(signature[26]), .B(N18), .Z(N19) );
  GTECH_OR2 C93 ( .A(signature[25]), .B(N19), .Z(N20) );
  GTECH_OR2 C94 ( .A(signature[24]), .B(N20), .Z(N21) );
  GTECH_OR2 C95 ( .A(signature[23]), .B(N21), .Z(N22) );
  GTECH_OR2 C96 ( .A(signature[22]), .B(N22), .Z(N23) );
  GTECH_OR2 C97 ( .A(signature[21]), .B(N23), .Z(N24) );
  GTECH_OR2 C98 ( .A(signature[20]), .B(N24), .Z(N25) );
  GTECH_OR2 C99 ( .A(signature[19]), .B(N25), .Z(N26) );
  GTECH_OR2 C100 ( .A(signature[18]), .B(N26), .Z(N27) );
  GTECH_OR2 C101 ( .A(signature[17]), .B(N27), .Z(N28) );
  GTECH_OR2 C102 ( .A(signature[16]), .B(N28), .Z(N29) );
  GTECH_OR2 C103 ( .A(signature[15]), .B(N29), .Z(N30) );
  GTECH_OR2 C104 ( .A(signature[14]), .B(N30), .Z(N31) );
  GTECH_OR2 C105 ( .A(signature[13]), .B(N31), .Z(N32) );
  GTECH_OR2 C106 ( .A(signature[12]), .B(N32), .Z(N33) );
  GTECH_OR2 C107 ( .A(signature[11]), .B(N33), .Z(N34) );
  GTECH_OR2 C108 ( .A(signature[10]), .B(N34), .Z(N35) );
  GTECH_OR2 C109 ( .A(signature[9]), .B(N35), .Z(N36) );
  GTECH_OR2 C110 ( .A(signature[8]), .B(N36), .Z(N37) );
  GTECH_OR2 C111 ( .A(signature[7]), .B(N37), .Z(N38) );
  GTECH_OR2 C112 ( .A(signature[6]), .B(N38), .Z(N39) );
  GTECH_OR2 C113 ( .A(signature[5]), .B(N39), .Z(N40) );
  GTECH_OR2 C114 ( .A(signature[4]), .B(N40), .Z(N41) );
  GTECH_OR2 C115 ( .A(signature[3]), .B(N41), .Z(N42) );
  GTECH_OR2 C116 ( .A(signature[2]), .B(N42), .Z(N43) );
  GTECH_OR2 C117 ( .A(signature[1]), .B(N43), .Z(N44) );
  GTECH_OR2 C118 ( .A(signature[0]), .B(N44), .Z(N45) );
  GTECH_NOT I_0 ( .A(N45), .Z(N46) );
  GTECH_AND2 C120 ( .A(bist_counter[6]), .B(bist_counter[7]), .Z(N47) );
  GTECH_AND2 C121 ( .A(bist_counter[5]), .B(N47), .Z(N48) );
  GTECH_AND2 C122 ( .A(bist_counter[4]), .B(N48), .Z(N49) );
  GTECH_AND2 C123 ( .A(bist_counter[3]), .B(N49), .Z(N50) );
  GTECH_AND2 C124 ( .A(bist_counter[2]), .B(N50), .Z(N51) );
  GTECH_AND2 C125 ( .A(bist_counter[1]), .B(N51), .Z(N52) );
  GTECH_AND2 C126 ( .A(bist_counter[0]), .B(N52), .Z(N53) );
  ADD_UNS_OP add_42 ( .A(bist_counter), .B(1'b1), .Z({N12, N11, N10, N9, N8, 
        N7, N6, N5}) );
  SELECT_OP C127 ( .DATA1(N53), .DATA2(1'b0), .CONTROL1(N0), .CONTROL2(N1), 
        .Z(N13) );
  GTECH_BUF B_0 ( .A(N4), .Z(N0) );
  GTECH_BUF B_1 ( .A(bist_done), .Z(N1) );
  GTECH_NOT I_1 ( .A(reset), .Z(N2) );
  GTECH_BUF B_2 ( .A(N2), .Z(N3) );
  GTECH_NOT I_2 ( .A(bist_done), .Z(N4) );
  GTECH_AND2 C136 ( .A(N3), .B(N4) );
  GTECH_AND2 C138 ( .A(bist_done), .B(N46), .Z(N14) );
endmodule

