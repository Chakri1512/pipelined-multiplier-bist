/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : S-2021.06-SP5
// Date      : Sat May 10 16:50:50 2025
/////////////////////////////////////////////////////////////


module lfsr16_multmode_1 ( clk, reset, out );
  output [15:0] out;
  input clk, reset;
  wire   N0, n1;
  wire   [15:0] shift_reg;

  DFFRPQX0P5A12TR shift_reg_reg_0_ ( .D(N0), .CK(clk), .R(reset), .Q(
        shift_reg[0]) );
  DFFRPQX0P5A12TR shift_reg_reg_2_ ( .D(shift_reg[1]), .CK(clk), .R(reset), 
        .Q(shift_reg[2]) );
  DFFRPQX0P5A12TR shift_reg_reg_4_ ( .D(shift_reg[3]), .CK(clk), .R(reset), 
        .Q(shift_reg[4]) );
  DFFRPQX0P5A12TR shift_reg_reg_6_ ( .D(shift_reg[5]), .CK(clk), .R(reset), 
        .Q(shift_reg[6]) );
  DFFRPQX0P5A12TR shift_reg_reg_8_ ( .D(shift_reg[7]), .CK(clk), .R(reset), 
        .Q(shift_reg[8]) );
  DFFRPQX0P5A12TR shift_reg_reg_10_ ( .D(shift_reg[9]), .CK(clk), .R(reset), 
        .Q(shift_reg[10]) );
  DFFRPQX0P5A12TR shift_reg_reg_12_ ( .D(shift_reg[11]), .CK(clk), .R(reset), 
        .Q(shift_reg[12]) );
  DFFRPQX0P5A12TR shift_reg_reg_14_ ( .D(shift_reg[13]), .CK(clk), .R(reset), 
        .Q(shift_reg[14]) );
  DFFQX0P5A12TR out_reg_15_ ( .D(shift_reg[15]), .CK(clk), .Q(out[15]) );
  DFFQX0P5A12TR out_reg_14_ ( .D(shift_reg[14]), .CK(clk), .Q(out[14]) );
  DFFQX0P5A12TR out_reg_13_ ( .D(shift_reg[13]), .CK(clk), .Q(out[13]) );
  DFFQX0P5A12TR out_reg_12_ ( .D(shift_reg[12]), .CK(clk), .Q(out[12]) );
  DFFQX0P5A12TR out_reg_11_ ( .D(shift_reg[11]), .CK(clk), .Q(out[11]) );
  DFFQX0P5A12TR out_reg_10_ ( .D(shift_reg[10]), .CK(clk), .Q(out[10]) );
  DFFQX0P5A12TR out_reg_9_ ( .D(shift_reg[9]), .CK(clk), .Q(out[9]) );
  DFFQX0P5A12TR out_reg_8_ ( .D(shift_reg[8]), .CK(clk), .Q(out[8]) );
  DFFQX0P5A12TR out_reg_7_ ( .D(shift_reg[7]), .CK(clk), .Q(out[7]) );
  DFFQX0P5A12TR out_reg_6_ ( .D(shift_reg[6]), .CK(clk), .Q(out[6]) );
  DFFQX0P5A12TR out_reg_5_ ( .D(shift_reg[5]), .CK(clk), .Q(out[5]) );
  DFFQX0P5A12TR out_reg_4_ ( .D(shift_reg[4]), .CK(clk), .Q(out[4]) );
  DFFQX0P5A12TR out_reg_3_ ( .D(shift_reg[3]), .CK(clk), .Q(out[3]) );
  DFFQX0P5A12TR out_reg_2_ ( .D(shift_reg[2]), .CK(clk), .Q(out[2]) );
  DFFQX0P5A12TR out_reg_1_ ( .D(shift_reg[1]), .CK(clk), .Q(out[1]) );
  DFFQX0P5A12TR out_reg_0_ ( .D(shift_reg[0]), .CK(clk), .Q(out[0]) );
  DFFSQX0P5A12TR shift_reg_reg_13_ ( .D(shift_reg[12]), .CK(clk), .SN(n1), .Q(
        shift_reg[13]) );
  DFFSQX0P5A12TR shift_reg_reg_15_ ( .D(shift_reg[14]), .CK(clk), .SN(n1), .Q(
        shift_reg[15]) );
  DFFSQX0P5A12TR shift_reg_reg_1_ ( .D(shift_reg[0]), .CK(clk), .SN(n1), .Q(
        shift_reg[1]) );
  DFFSQX0P5A12TR shift_reg_reg_3_ ( .D(shift_reg[2]), .CK(clk), .SN(n1), .Q(
        shift_reg[3]) );
  DFFSQX0P5A12TR shift_reg_reg_5_ ( .D(shift_reg[4]), .CK(clk), .SN(n1), .Q(
        shift_reg[5]) );
  DFFSQX0P5A12TR shift_reg_reg_7_ ( .D(shift_reg[6]), .CK(clk), .SN(n1), .Q(
        shift_reg[7]) );
  DFFSQX0P5A12TR shift_reg_reg_9_ ( .D(shift_reg[8]), .CK(clk), .SN(n1), .Q(
        shift_reg[9]) );
  DFFSQX0P5A12TR shift_reg_reg_11_ ( .D(shift_reg[10]), .CK(clk), .SN(n1), .Q(
        shift_reg[11]) );
  XOR2X0P5A12TR U3 ( .A(shift_reg[13]), .B(shift_reg[15]), .Y(N0) );
  INVX0P5BA12TR U4 ( .A(reset), .Y(n1) );
endmodule


module lfsr16_multmode_0 ( clk, reset, out );
  output [15:0] out;
  input clk, reset;
  wire   N0, n2;
  wire   [15:0] shift_reg;

  DFFRPQX0P5A12TR shift_reg_reg_0_ ( .D(N0), .CK(clk), .R(reset), .Q(
        shift_reg[0]) );
  DFFRPQX0P5A12TR shift_reg_reg_2_ ( .D(shift_reg[1]), .CK(clk), .R(reset), 
        .Q(shift_reg[2]) );
  DFFRPQX0P5A12TR shift_reg_reg_4_ ( .D(shift_reg[3]), .CK(clk), .R(reset), 
        .Q(shift_reg[4]) );
  DFFRPQX0P5A12TR shift_reg_reg_6_ ( .D(shift_reg[5]), .CK(clk), .R(reset), 
        .Q(shift_reg[6]) );
  DFFRPQX0P5A12TR shift_reg_reg_8_ ( .D(shift_reg[7]), .CK(clk), .R(reset), 
        .Q(shift_reg[8]) );
  DFFRPQX0P5A12TR shift_reg_reg_10_ ( .D(shift_reg[9]), .CK(clk), .R(reset), 
        .Q(shift_reg[10]) );
  DFFRPQX0P5A12TR shift_reg_reg_12_ ( .D(shift_reg[11]), .CK(clk), .R(reset), 
        .Q(shift_reg[12]) );
  DFFRPQX0P5A12TR shift_reg_reg_14_ ( .D(shift_reg[13]), .CK(clk), .R(reset), 
        .Q(shift_reg[14]) );
  DFFQX0P5A12TR out_reg_15_ ( .D(shift_reg[15]), .CK(clk), .Q(out[15]) );
  DFFQX0P5A12TR out_reg_14_ ( .D(shift_reg[14]), .CK(clk), .Q(out[14]) );
  DFFQX0P5A12TR out_reg_13_ ( .D(shift_reg[13]), .CK(clk), .Q(out[13]) );
  DFFQX0P5A12TR out_reg_12_ ( .D(shift_reg[12]), .CK(clk), .Q(out[12]) );
  DFFQX0P5A12TR out_reg_11_ ( .D(shift_reg[11]), .CK(clk), .Q(out[11]) );
  DFFQX0P5A12TR out_reg_10_ ( .D(shift_reg[10]), .CK(clk), .Q(out[10]) );
  DFFQX0P5A12TR out_reg_9_ ( .D(shift_reg[9]), .CK(clk), .Q(out[9]) );
  DFFQX0P5A12TR out_reg_8_ ( .D(shift_reg[8]), .CK(clk), .Q(out[8]) );
  DFFQX0P5A12TR out_reg_7_ ( .D(shift_reg[7]), .CK(clk), .Q(out[7]) );
  DFFQX0P5A12TR out_reg_6_ ( .D(shift_reg[6]), .CK(clk), .Q(out[6]) );
  DFFQX0P5A12TR out_reg_5_ ( .D(shift_reg[5]), .CK(clk), .Q(out[5]) );
  DFFQX0P5A12TR out_reg_4_ ( .D(shift_reg[4]), .CK(clk), .Q(out[4]) );
  DFFQX0P5A12TR out_reg_3_ ( .D(shift_reg[3]), .CK(clk), .Q(out[3]) );
  DFFQX0P5A12TR out_reg_2_ ( .D(shift_reg[2]), .CK(clk), .Q(out[2]) );
  DFFQX0P5A12TR out_reg_1_ ( .D(shift_reg[1]), .CK(clk), .Q(out[1]) );
  DFFQX0P5A12TR out_reg_0_ ( .D(shift_reg[0]), .CK(clk), .Q(out[0]) );
  DFFSQX0P5A12TR shift_reg_reg_11_ ( .D(shift_reg[10]), .CK(clk), .SN(n2), .Q(
        shift_reg[11]) );
  DFFSQX0P5A12TR shift_reg_reg_15_ ( .D(shift_reg[14]), .CK(clk), .SN(n2), .Q(
        shift_reg[15]) );
  DFFSQX0P5A12TR shift_reg_reg_1_ ( .D(shift_reg[0]), .CK(clk), .SN(n2), .Q(
        shift_reg[1]) );
  DFFSQX0P5A12TR shift_reg_reg_3_ ( .D(shift_reg[2]), .CK(clk), .SN(n2), .Q(
        shift_reg[3]) );
  DFFSQX0P5A12TR shift_reg_reg_5_ ( .D(shift_reg[4]), .CK(clk), .SN(n2), .Q(
        shift_reg[5]) );
  DFFSQX0P5A12TR shift_reg_reg_7_ ( .D(shift_reg[6]), .CK(clk), .SN(n2), .Q(
        shift_reg[7]) );
  DFFSQX0P5A12TR shift_reg_reg_9_ ( .D(shift_reg[8]), .CK(clk), .SN(n2), .Q(
        shift_reg[9]) );
  DFFSQX0P5A12TR shift_reg_reg_13_ ( .D(shift_reg[12]), .CK(clk), .SN(n2), .Q(
        shift_reg[13]) );
  XOR2X0P5A12TR U3 ( .A(shift_reg[13]), .B(shift_reg[15]), .Y(N0) );
  INVX0P5BA12TR U4 ( .A(reset), .Y(n2) );
endmodule


module multmode ( clk, reset, testmode, a_in, b_in, a_out, b_out );
  input [15:0] a_in;
  input [15:0] b_in;
  output [15:0] a_out;
  output [15:0] b_out;
  input clk, reset, testmode;
  wire   n2, n3, n4, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31,
         n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45,
         n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59,
         n60, n61, n62, n63, n64, n65, n66, n67, n68, n69;
  wire   [15:0] rand_a;
  wire   [15:0] rand_b;

  INVX6BA12TR U36 ( .A(n2), .Y(n3) );
  INVX6BA12TR U37 ( .A(n2), .Y(n4) );
  INVX0P6BA12TR U38 ( .A(b_in[0]), .Y(n7) );
  MXIT2X1A12TR U40 ( .A(n7), .B(n6), .S0(n4), .Y(b_out[0]) );
  INVX0P6BA12TR U41 ( .A(b_in[1]), .Y(n9) );
  INVX0P6BA12TR U42 ( .A(rand_b[1]), .Y(n8) );
  MXIT2X1A12TR U43 ( .A(n9), .B(n8), .S0(n3), .Y(b_out[1]) );
  INVX0P6BA12TR U44 ( .A(b_in[2]), .Y(n11) );
  INVX0P6BA12TR U45 ( .A(rand_b[2]), .Y(n10) );
  MXIT2X1A12TR U46 ( .A(n11), .B(n10), .S0(n4), .Y(b_out[2]) );
  INVX0P6BA12TR U47 ( .A(b_in[3]), .Y(n13) );
  INVX0P6BA12TR U48 ( .A(rand_b[3]), .Y(n12) );
  MXIT2X1A12TR U49 ( .A(n13), .B(n12), .S0(n4), .Y(b_out[3]) );
  INVX0P6BA12TR U50 ( .A(b_in[4]), .Y(n15) );
  INVX0P6BA12TR U51 ( .A(rand_b[4]), .Y(n14) );
  MXIT2X1A12TR U52 ( .A(n15), .B(n14), .S0(n3), .Y(b_out[4]) );
  INVX0P6BA12TR U53 ( .A(b_in[5]), .Y(n17) );
  INVX0P6BA12TR U54 ( .A(rand_b[5]), .Y(n16) );
  MXIT2X1A12TR U55 ( .A(n17), .B(n16), .S0(n4), .Y(b_out[5]) );
  INVX0P6BA12TR U56 ( .A(b_in[6]), .Y(n19) );
  MXIT2X1A12TR U58 ( .A(n19), .B(n18), .S0(n3), .Y(b_out[6]) );
  INVX0P6BA12TR U59 ( .A(b_in[7]), .Y(n21) );
  INVX0P6BA12TR U60 ( .A(rand_b[7]), .Y(n20) );
  MXIT2X1A12TR U61 ( .A(n21), .B(n20), .S0(n4), .Y(b_out[7]) );
  INVX0P6BA12TR U62 ( .A(b_in[8]), .Y(n23) );
  INVX0P6BA12TR U63 ( .A(rand_b[8]), .Y(n22) );
  MXIT2X1A12TR U64 ( .A(n23), .B(n22), .S0(n3), .Y(b_out[8]) );
  INVX0P6BA12TR U65 ( .A(b_in[9]), .Y(n25) );
  INVX0P6BA12TR U66 ( .A(rand_b[9]), .Y(n24) );
  MXIT2X1A12TR U67 ( .A(n25), .B(n24), .S0(n3), .Y(b_out[9]) );
  INVX0P6BA12TR U68 ( .A(b_in[10]), .Y(n27) );
  INVX0P6BA12TR U69 ( .A(rand_b[10]), .Y(n26) );
  MXIT2X1A12TR U70 ( .A(n27), .B(n26), .S0(n4), .Y(b_out[10]) );
  INVX0P6BA12TR U71 ( .A(b_in[11]), .Y(n29) );
  INVX0P6BA12TR U72 ( .A(rand_b[11]), .Y(n28) );
  MXIT2X1A12TR U73 ( .A(n29), .B(n28), .S0(n3), .Y(b_out[11]) );
  INVX0P6BA12TR U74 ( .A(b_in[12]), .Y(n31) );
  INVX0P6BA12TR U75 ( .A(rand_b[12]), .Y(n30) );
  MXIT2X1A12TR U76 ( .A(n31), .B(n30), .S0(n3), .Y(b_out[12]) );
  INVX0P6BA12TR U78 ( .A(rand_b[13]), .Y(n32) );
  MXIT2X1A12TR U79 ( .A(n33), .B(n32), .S0(n3), .Y(b_out[13]) );
  INVX0P6BA12TR U80 ( .A(b_in[14]), .Y(n35) );
  INVX0P6BA12TR U81 ( .A(rand_b[14]), .Y(n34) );
  MXIT2X1A12TR U82 ( .A(n35), .B(n34), .S0(n4), .Y(b_out[14]) );
  INVX0P6BA12TR U83 ( .A(b_in[15]), .Y(n37) );
  INVX0P6BA12TR U84 ( .A(rand_b[15]), .Y(n36) );
  MXIT2X1A12TR U85 ( .A(n37), .B(n36), .S0(n4), .Y(b_out[15]) );
  INVX0P6BA12TR U86 ( .A(a_in[0]), .Y(n39) );
  INVX0P6BA12TR U87 ( .A(rand_a[0]), .Y(n38) );
  MXIT2X1A12TR U88 ( .A(n39), .B(n38), .S0(n4), .Y(a_out[0]) );
  INVX0P6BA12TR U89 ( .A(a_in[1]), .Y(n41) );
  INVX0P6BA12TR U90 ( .A(rand_a[1]), .Y(n40) );
  MXIT2X1A12TR U91 ( .A(n41), .B(n40), .S0(n3), .Y(a_out[1]) );
  INVX0P6BA12TR U92 ( .A(a_in[2]), .Y(n43) );
  INVX0P6BA12TR U93 ( .A(rand_a[2]), .Y(n42) );
  MXIT2X1A12TR U94 ( .A(n43), .B(n42), .S0(n3), .Y(a_out[2]) );
  INVX0P6BA12TR U95 ( .A(a_in[3]), .Y(n45) );
  INVX0P6BA12TR U96 ( .A(rand_a[3]), .Y(n44) );
  MXIT2X1A12TR U97 ( .A(n45), .B(n44), .S0(n4), .Y(a_out[3]) );
  INVX0P6BA12TR U98 ( .A(a_in[4]), .Y(n47) );
  INVX0P6BA12TR U99 ( .A(rand_a[4]), .Y(n46) );
  MXIT2X1A12TR U100 ( .A(n47), .B(n46), .S0(n4), .Y(a_out[4]) );
  INVX0P6BA12TR U101 ( .A(a_in[5]), .Y(n49) );
  MXIT2X1A12TR U103 ( .A(n49), .B(n48), .S0(n3), .Y(a_out[5]) );
  INVX0P6BA12TR U104 ( .A(a_in[6]), .Y(n51) );
  INVX0P6BA12TR U105 ( .A(rand_a[6]), .Y(n50) );
  MXIT2X1A12TR U106 ( .A(n51), .B(n50), .S0(n3), .Y(a_out[6]) );
  INVX0P6BA12TR U107 ( .A(a_in[7]), .Y(n53) );
  INVX0P6BA12TR U108 ( .A(rand_a[7]), .Y(n52) );
  MXIT2X1A12TR U109 ( .A(n53), .B(n52), .S0(n4), .Y(a_out[7]) );
  INVX0P6BA12TR U110 ( .A(a_in[8]), .Y(n55) );
  INVX0P6BA12TR U111 ( .A(rand_a[8]), .Y(n54) );
  MXIT2X1A12TR U112 ( .A(n55), .B(n54), .S0(n3), .Y(a_out[8]) );
  INVX0P6BA12TR U113 ( .A(a_in[9]), .Y(n57) );
  INVX0P6BA12TR U114 ( .A(rand_a[9]), .Y(n56) );
  MXIT2X1A12TR U115 ( .A(n57), .B(n56), .S0(n4), .Y(a_out[9]) );
  INVX0P6BA12TR U116 ( .A(a_in[10]), .Y(n59) );
  INVX0P6BA12TR U117 ( .A(rand_a[10]), .Y(n58) );
  MXIT2X1A12TR U118 ( .A(n59), .B(n58), .S0(n4), .Y(a_out[10]) );
  INVX0P6BA12TR U119 ( .A(a_in[11]), .Y(n61) );
  INVX0P6BA12TR U120 ( .A(rand_a[11]), .Y(n60) );
  MXIT2X1A12TR U121 ( .A(n61), .B(n60), .S0(n3), .Y(a_out[11]) );
  INVX0P6BA12TR U123 ( .A(rand_a[12]), .Y(n62) );
  MXIT2X1A12TR U124 ( .A(n63), .B(n62), .S0(n3), .Y(a_out[12]) );
  INVX0P6BA12TR U125 ( .A(a_in[13]), .Y(n65) );
  INVX0P6BA12TR U126 ( .A(rand_a[13]), .Y(n64) );
  MXIT2X1A12TR U127 ( .A(n65), .B(n64), .S0(n4), .Y(a_out[13]) );
  INVX0P6BA12TR U128 ( .A(a_in[14]), .Y(n67) );
  INVX0P6BA12TR U129 ( .A(rand_a[14]), .Y(n66) );
  MXIT2X1A12TR U130 ( .A(n67), .B(n66), .S0(n4), .Y(a_out[14]) );
  INVX0P6BA12TR U131 ( .A(a_in[15]), .Y(n69) );
  INVX0P6BA12TR U132 ( .A(rand_a[15]), .Y(n68) );
  MXIT2X1A12TR U133 ( .A(n69), .B(n68), .S0(n3), .Y(a_out[15]) );
  INVX0P5BA12TR U34 ( .A(rand_b[0]), .Y(n6) );
  INVX0P5BA12TR U35 ( .A(rand_b[6]), .Y(n18) );
  INVX0P5BA12TR U39 ( .A(b_in[13]), .Y(n33) );
  INVX0P5BA12TR U57 ( .A(rand_a[5]), .Y(n48) );
  INVX0P5BA12TR U77 ( .A(a_in[12]), .Y(n63) );
  INVX3A12TR U102 ( .A(testmode), .Y(n2) );
  lfsr16_multmode_1 lfsr_a ( .clk(clk), .reset(reset), .out(rand_a) );
  lfsr16_multmode_0 lfsr_b ( .clk(clk), .reset(reset), .out(rand_b) );
endmodule

