/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : S-2021.06-SP5
// Date      : Sun Feb 23 23:51:42 2025
/////////////////////////////////////////////////////////////


module sa16_validate_1 ( clk, reset, in, out );
  input [15:0] in;
  output [15:0] out;
  input clk, reset;
  wire   n1;
  wire   [15:0] lfsr_next;

  DFFSQX0P5A12TR lfsr_reg_2_ ( .D(lfsr_next[2]), .CK(clk), .SN(n1), .Q(out[2])
         );
  DFFSQX0P5A12TR lfsr_reg_11_ ( .D(lfsr_next[11]), .CK(clk), .SN(n1), .Q(
        out[11]) );
  DFFSQX0P5A12TR lfsr_reg_14_ ( .D(lfsr_next[14]), .CK(clk), .SN(n1), .Q(
        out[14]) );
  DFFSQX0P5A12TR lfsr_reg_4_ ( .D(lfsr_next[4]), .CK(clk), .SN(n1), .Q(out[4])
         );
  DFFSQX0P5A12TR lfsr_reg_1_ ( .D(lfsr_next[1]), .CK(clk), .SN(n1), .Q(out[1])
         );
  DFFSQX0P5A12TR lfsr_reg_13_ ( .D(lfsr_next[13]), .CK(clk), .SN(n1), .Q(
        out[13]) );
  DFFSQX0P5A12TR lfsr_reg_10_ ( .D(lfsr_next[10]), .CK(clk), .SN(n1), .Q(
        out[10]) );
  DFFSQX0P5A12TR lfsr_reg_6_ ( .D(lfsr_next[6]), .CK(clk), .SN(n1), .Q(out[6])
         );
  DFFSQX0P5A12TR lfsr_reg_5_ ( .D(lfsr_next[5]), .CK(clk), .SN(n1), .Q(out[5])
         );
  DFFSQX0P5A12TR lfsr_reg_3_ ( .D(lfsr_next[3]), .CK(clk), .SN(n1), .Q(out[3])
         );
  DFFSQX0P5A12TR lfsr_reg_15_ ( .D(lfsr_next[15]), .CK(clk), .SN(n1), .Q(
        out[15]) );
  DFFSQX0P5A12TR lfsr_reg_7_ ( .D(lfsr_next[7]), .CK(clk), .SN(n1), .Q(out[7])
         );
  DFFSQX0P5A12TR lfsr_reg_12_ ( .D(lfsr_next[12]), .CK(clk), .SN(n1), .Q(
        out[12]) );
  DFFSQX0P5A12TR lfsr_reg_9_ ( .D(lfsr_next[9]), .CK(clk), .SN(n1), .Q(out[9])
         );
  DFFSQX0P5A12TR lfsr_reg_0_ ( .D(lfsr_next[0]), .CK(clk), .SN(n1), .Q(out[0])
         );
  DFFSQX0P5A12TR lfsr_reg_8_ ( .D(lfsr_next[8]), .CK(clk), .SN(n1), .Q(out[8])
         );
  INVX0P5BA12TR U3 ( .A(reset), .Y(n1) );
  XOR2X0P5A12TR U4 ( .A(out[7]), .B(in[8]), .Y(lfsr_next[8]) );
  XOR2X0P5A12TR U5 ( .A(out[5]), .B(in[6]), .Y(lfsr_next[6]) );
  XOR2X0P5A12TR U6 ( .A(out[8]), .B(in[9]), .Y(lfsr_next[9]) );
  XOR2X0P5A12TR U7 ( .A(out[15]), .B(in[0]), .Y(lfsr_next[0]) );
  XOR2X0P5A12TR U8 ( .A(out[0]), .B(in[1]), .Y(lfsr_next[1]) );
  XOR2X0P5A12TR U9 ( .A(out[3]), .B(in[4]), .Y(lfsr_next[4]) );
  XOR2X0P5A12TR U10 ( .A(out[12]), .B(in[13]), .Y(lfsr_next[13]) );
  XOR2X0P5A12TR U11 ( .A(out[10]), .B(in[11]), .Y(lfsr_next[11]) );
  XOR2X0P5A12TR U12 ( .A(out[11]), .B(in[12]), .Y(lfsr_next[12]) );
  XOR2X0P5A12TR U13 ( .A(out[14]), .B(in[15]), .Y(lfsr_next[15]) );
  XOR2X0P5A12TR U14 ( .A(out[4]), .B(in[5]), .Y(lfsr_next[5]) );
  XOR3X0P5A12TR U15 ( .A(out[15]), .B(out[6]), .C(in[7]), .Y(lfsr_next[7]) );
  XOR3X0P5A12TR U16 ( .A(out[15]), .B(in[10]), .C(out[9]), .Y(lfsr_next[10])
         );
  XOR2X0P5A12TR U17 ( .A(out[13]), .B(in[14]), .Y(lfsr_next[14]) );
  XOR2X0P5A12TR U18 ( .A(out[1]), .B(in[2]), .Y(lfsr_next[2]) );
  XOR3X0P5A12TR U19 ( .A(out[15]), .B(out[2]), .C(in[3]), .Y(lfsr_next[3]) );
endmodule


module sa16_validate_0 ( clk, reset, in, out );
  input [15:0] in;
  output [15:0] out;
  input clk, reset;
  wire   n2;
  wire   [15:0] lfsr_next;

  DFFSQX0P5A12TR lfsr_reg_5_ ( .D(lfsr_next[5]), .CK(clk), .SN(n2), .Q(out[5])
         );
  DFFSQX0P5A12TR lfsr_reg_11_ ( .D(lfsr_next[11]), .CK(clk), .SN(n2), .Q(
        out[11]) );
  DFFSQX0P5A12TR lfsr_reg_3_ ( .D(lfsr_next[3]), .CK(clk), .SN(n2), .Q(out[3])
         );
  DFFSQX0P5A12TR lfsr_reg_10_ ( .D(lfsr_next[10]), .CK(clk), .SN(n2), .Q(
        out[10]) );
  DFFSQX0P5A12TR lfsr_reg_8_ ( .D(lfsr_next[8]), .CK(clk), .SN(n2), .Q(out[8])
         );
  DFFSQX0P5A12TR lfsr_reg_1_ ( .D(lfsr_next[1]), .CK(clk), .SN(n2), .Q(out[1])
         );
  DFFSQX0P5A12TR lfsr_reg_6_ ( .D(lfsr_next[6]), .CK(clk), .SN(n2), .Q(out[6])
         );
  DFFSQX0P5A12TR lfsr_reg_9_ ( .D(lfsr_next[9]), .CK(clk), .SN(n2), .Q(out[9])
         );
  DFFSQX0P5A12TR lfsr_reg_0_ ( .D(lfsr_next[0]), .CK(clk), .SN(n2), .Q(out[0])
         );
  DFFSQX0P5A12TR lfsr_reg_14_ ( .D(lfsr_next[14]), .CK(clk), .SN(n2), .Q(
        out[14]) );
  DFFSQX0P5A12TR lfsr_reg_2_ ( .D(lfsr_next[2]), .CK(clk), .SN(n2), .Q(out[2])
         );
  DFFSQX0P5A12TR lfsr_reg_13_ ( .D(lfsr_next[13]), .CK(clk), .SN(n2), .Q(
        out[13]) );
  DFFSQX0P5A12TR lfsr_reg_7_ ( .D(lfsr_next[7]), .CK(clk), .SN(n2), .Q(out[7])
         );
  DFFSQX0P5A12TR lfsr_reg_15_ ( .D(lfsr_next[15]), .CK(clk), .SN(n2), .Q(
        out[15]) );
  DFFSQX0P5A12TR lfsr_reg_4_ ( .D(lfsr_next[4]), .CK(clk), .SN(n2), .Q(out[4])
         );
  DFFSQX0P5A12TR lfsr_reg_12_ ( .D(lfsr_next[12]), .CK(clk), .SN(n2), .Q(
        out[12]) );
  INVX0P5BA12TR U3 ( .A(reset), .Y(n2) );
  XOR2X0P5A12TR U4 ( .A(out[12]), .B(in[13]), .Y(lfsr_next[13]) );
  XOR2X0P5A12TR U5 ( .A(out[14]), .B(in[15]), .Y(lfsr_next[15]) );
  XOR2X0P5A12TR U6 ( .A(out[13]), .B(in[14]), .Y(lfsr_next[14]) );
  XOR2X0P5A12TR U7 ( .A(out[15]), .B(in[0]), .Y(lfsr_next[0]) );
  XOR2X0P5A12TR U8 ( .A(out[4]), .B(in[5]), .Y(lfsr_next[5]) );
  XOR2X0P5A12TR U9 ( .A(out[7]), .B(in[8]), .Y(lfsr_next[8]) );
  XOR2X0P5A12TR U10 ( .A(out[0]), .B(in[1]), .Y(lfsr_next[1]) );
  XOR2X0P5A12TR U11 ( .A(out[11]), .B(in[12]), .Y(lfsr_next[12]) );
  XOR2X0P5A12TR U12 ( .A(out[5]), .B(in[6]), .Y(lfsr_next[6]) );
  XOR2X0P5A12TR U13 ( .A(out[3]), .B(in[4]), .Y(lfsr_next[4]) );
  XOR2X0P5A12TR U14 ( .A(out[8]), .B(in[9]), .Y(lfsr_next[9]) );
  XOR2X0P5A12TR U15 ( .A(out[1]), .B(in[2]), .Y(lfsr_next[2]) );
  XOR3X0P5A12TR U16 ( .A(out[15]), .B(out[6]), .C(in[7]), .Y(lfsr_next[7]) );
  XOR2X0P5A12TR U17 ( .A(out[10]), .B(in[11]), .Y(lfsr_next[11]) );
  XOR3X0P5A12TR U18 ( .A(out[15]), .B(out[2]), .C(in[3]), .Y(lfsr_next[3]) );
  XOR3X0P5A12TR U19 ( .A(out[15]), .B(in[10]), .C(out[9]), .Y(lfsr_next[10])
         );
endmodule


module validate ( clk, reset, result, fail, signature );
  input [31:0] result;
  output [31:0] signature;
  input clk, reset;
  output fail;
  wire   bist_done, n3, n4, n5, n6, n7, n8, n9, n10, n27, n28, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46,
         n47, n48, n49, n50, n51, n52, n53, n54, n55, n56;
  wire   [7:0] bist_counter;

  DFFRPQX0P5A12TR bist_done_reg ( .D(n28), .CK(clk), .R(reset), .Q(bist_done)
         );
  DFFRPQX0P5A12TR bist_counter_reg_0_ ( .D(n10), .CK(clk), .R(reset), .Q(
        bist_counter[0]) );
  DFFRPQX0P5A12TR bist_counter_reg_7_ ( .D(n9), .CK(clk), .R(reset), .Q(
        bist_counter[7]) );
  DFFRPQX0P5A12TR bist_counter_reg_6_ ( .D(n8), .CK(clk), .R(reset), .Q(
        bist_counter[6]) );
  DFFRPQX0P5A12TR bist_counter_reg_5_ ( .D(n7), .CK(clk), .R(reset), .Q(
        bist_counter[5]) );
  DFFRPQX0P5A12TR bist_counter_reg_4_ ( .D(n6), .CK(clk), .R(reset), .Q(
        bist_counter[4]) );
  DFFRPQX0P5A12TR bist_counter_reg_3_ ( .D(n5), .CK(clk), .R(reset), .Q(
        bist_counter[3]) );
  DFFRPQX0P5A12TR bist_counter_reg_2_ ( .D(n4), .CK(clk), .R(reset), .Q(
        bist_counter[2]) );
  DFFRPQX0P5A12TR bist_counter_reg_1_ ( .D(n3), .CK(clk), .R(reset), .Q(
        bist_counter[1]) );
  DFFRPQX0P5A12TR fail_reg ( .D(n27), .CK(clk), .R(reset), .Q(fail) );
  INVX0P5BA12TR U32 ( .A(bist_counter[0]), .Y(n30) );
  NOR2X0P5MA12TR U33 ( .A(bist_done), .B(n30), .Y(n35) );
  AOI21X0P5A12TR U34 ( .A0(bist_done), .A1(n30), .B0(n35), .Y(n10) );
  INVX0P5BA12TR U35 ( .A(bist_done), .Y(n39) );
  NAND3X0P5MA12TR U36 ( .A(bist_counter[0]), .B(bist_counter[1]), .C(n39), .Y(
        n34) );
  AND3X0P5A12TR U37 ( .A(bist_counter[0]), .B(bist_counter[2]), .C(
        bist_counter[1]), .Y(n31) );
  AND2X0P5A12TR U38 ( .A(n31), .B(n39), .Y(n54) );
  AOI2XB1X0P5A12TR U39 ( .A1N(bist_counter[2]), .A0(n34), .B0(n54), .Y(n4) );
  NAND3X0P5MA12TR U40 ( .A(n31), .B(bist_counter[3]), .C(n39), .Y(n53) );
  NAND3X0P5MA12TR U41 ( .A(n31), .B(bist_counter[4]), .C(bist_counter[3]), .Y(
        n37) );
  NOR2X0P5MA12TR U42 ( .A(bist_done), .B(n37), .Y(n32) );
  AOI2XB1X0P5A12TR U43 ( .A1N(bist_counter[4]), .A0(n53), .B0(n32), .Y(n6) );
  NOR2X0P5MA12TR U44 ( .A(n32), .B(bist_counter[5]), .Y(n33) );
  AND2X0P5A12TR U45 ( .A(n32), .B(bist_counter[5]), .Y(n55) );
  NOR2X0P5MA12TR U46 ( .A(n33), .B(n55), .Y(n7) );
  OA21X0P5A12TR U47 ( .A0(bist_counter[1]), .A1(n35), .B0(n34), .Y(n3) );
  NAND3X0P5MA12TR U48 ( .A(bist_counter[7]), .B(bist_counter[5]), .C(
        bist_counter[6]), .Y(n36) );
  OAI21X0P5A12TR U49 ( .A0(n37), .A1(n36), .B0(n39), .Y(n28) );
  NOR2X0P5MA12TR U50 ( .A(signature[5]), .B(signature[11]), .Y(n44) );
  OR4X0P5A12TR U51 ( .A(signature[0]), .B(signature[1]), .C(signature[2]), .D(
        signature[9]), .Y(n38) );
  NOR3X0P5MA12TR U52 ( .A(signature[30]), .B(signature[31]), .C(n38), .Y(n43)
         );
  NOR3X0P5MA12TR U53 ( .A(signature[17]), .B(signature[8]), .C(n39), .Y(n42)
         );
  OR4X0P5A12TR U54 ( .A(signature[12]), .B(signature[13]), .C(signature[6]), 
        .D(signature[7]), .Y(n40) );
  NOR3X0P5MA12TR U55 ( .A(signature[10]), .B(signature[19]), .C(n40), .Y(n41)
         );
  NAND4X0P5MA12TR U56 ( .A(n44), .B(n43), .C(n42), .D(n41), .Y(n52) );
  NOR2X0P5MA12TR U57 ( .A(signature[18]), .B(signature[27]), .Y(n50) );
  OR4X0P5A12TR U58 ( .A(signature[14]), .B(signature[15]), .C(signature[16]), 
        .D(signature[28]), .Y(n45) );
  NOR3X0P5MA12TR U59 ( .A(signature[20]), .B(signature[21]), .C(n45), .Y(n49)
         );
  NOR2X0P5MA12TR U60 ( .A(signature[3]), .B(signature[29]), .Y(n48) );
  OR4X0P5A12TR U61 ( .A(signature[24]), .B(signature[25]), .C(signature[26]), 
        .D(signature[4]), .Y(n46) );
  NOR3X0P5MA12TR U62 ( .A(signature[22]), .B(signature[23]), .C(n46), .Y(n47)
         );
  NAND4X0P5MA12TR U63 ( .A(n50), .B(n49), .C(n48), .D(n47), .Y(n51) );
  OAI21BX0P5A12TR U64 ( .A0(n52), .A1(n51), .B0N(fail), .Y(n27) );
  OA21X0P5A12TR U65 ( .A0(bist_counter[3]), .A1(n54), .B0(n53), .Y(n5) );
  NAND2X0P5MA12TR U66 ( .A(n55), .B(bist_counter[6]), .Y(n56) );
  OA21X0P5A12TR U67 ( .A0(n55), .A1(bist_counter[6]), .B0(n56), .Y(n8) );
  XNOR2X0P5A12TR U68 ( .A(bist_counter[7]), .B(n56), .Y(n9) );
  sa16_validate_1 sa_upper ( .clk(clk), .reset(reset), .in(result[31:16]), 
        .out(signature[31:16]) );
  sa16_validate_0 sa_lower ( .clk(clk), .reset(reset), .in(result[15:0]), 
        .out(signature[15:0]) );
endmodule

