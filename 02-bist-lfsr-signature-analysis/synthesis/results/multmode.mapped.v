/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : S-2021.06-SP5
// Date      : Sun Feb 23 23:50:36 2025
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
  INVX0P5BA12TR U3 ( .A(reset), .Y(n1) );
  XOR2X0P5A12TR U4 ( .A(shift_reg[13]), .B(shift_reg[15]), .Y(N0) );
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
  INVX0P5BA12TR U3 ( .A(reset), .Y(n2) );
  XOR2X0P5A12TR U4 ( .A(shift_reg[13]), .B(shift_reg[15]), .Y(N0) );
endmodule


module multmode ( clk, reset, testmode, a_in, b_in, a_out, b_out );
  input [15:0] a_in;
  input [15:0] b_in;
  output [15:0] a_out;
  output [15:0] b_out;
  input clk, reset, testmode;
  wire   n2;
  wire   [15:0] rand_a;
  wire   [15:0] rand_b;

  INVX0P6BA12TR U34 ( .A(testmode), .Y(n2) );
  AO22X0P5A12TR U35 ( .A0(testmode), .A1(rand_b[0]), .B0(n2), .B1(b_in[0]), 
        .Y(b_out[0]) );
  AO22X0P5A12TR U36 ( .A0(testmode), .A1(rand_b[6]), .B0(n2), .B1(b_in[6]), 
        .Y(b_out[6]) );
  AO22X0P5A12TR U37 ( .A0(testmode), .A1(rand_a[5]), .B0(n2), .B1(a_in[5]), 
        .Y(a_out[5]) );
  AO22X0P5A12TR U38 ( .A0(testmode), .A1(rand_b[1]), .B0(n2), .B1(b_in[1]), 
        .Y(b_out[1]) );
  AO22X0P5A12TR U39 ( .A0(testmode), .A1(rand_a[14]), .B0(n2), .B1(a_in[14]), 
        .Y(a_out[14]) );
  AO22X0P5A12TR U40 ( .A0(testmode), .A1(rand_a[13]), .B0(n2), .B1(a_in[13]), 
        .Y(a_out[13]) );
  AO22X0P5A12TR U41 ( .A0(testmode), .A1(rand_a[12]), .B0(n2), .B1(a_in[12]), 
        .Y(a_out[12]) );
  AO22X0P5A12TR U42 ( .A0(testmode), .A1(rand_a[11]), .B0(n2), .B1(a_in[11]), 
        .Y(a_out[11]) );
  AO22X0P5A12TR U43 ( .A0(testmode), .A1(rand_a[10]), .B0(n2), .B1(a_in[10]), 
        .Y(a_out[10]) );
  AO22X0P5A12TR U44 ( .A0(testmode), .A1(rand_a[9]), .B0(n2), .B1(a_in[9]), 
        .Y(a_out[9]) );
  AO22X0P5A12TR U45 ( .A0(testmode), .A1(rand_a[8]), .B0(n2), .B1(a_in[8]), 
        .Y(a_out[8]) );
  AO22X0P5A12TR U46 ( .A0(testmode), .A1(rand_a[7]), .B0(n2), .B1(a_in[7]), 
        .Y(a_out[7]) );
  AO22X0P5A12TR U47 ( .A0(testmode), .A1(rand_a[6]), .B0(n2), .B1(a_in[6]), 
        .Y(a_out[6]) );
  AO22X0P5A12TR U48 ( .A0(testmode), .A1(rand_a[4]), .B0(n2), .B1(a_in[4]), 
        .Y(a_out[4]) );
  AO22X0P5A12TR U49 ( .A0(testmode), .A1(rand_a[3]), .B0(n2), .B1(a_in[3]), 
        .Y(a_out[3]) );
  AO22X0P5A12TR U50 ( .A0(testmode), .A1(rand_a[2]), .B0(n2), .B1(a_in[2]), 
        .Y(a_out[2]) );
  AO22X0P5A12TR U51 ( .A0(testmode), .A1(rand_a[1]), .B0(n2), .B1(a_in[1]), 
        .Y(a_out[1]) );
  AO22X0P5A12TR U52 ( .A0(testmode), .A1(rand_a[0]), .B0(n2), .B1(a_in[0]), 
        .Y(a_out[0]) );
  AO22X0P5A12TR U53 ( .A0(testmode), .A1(rand_a[15]), .B0(n2), .B1(a_in[15]), 
        .Y(a_out[15]) );
  AO22X0P5A12TR U54 ( .A0(testmode), .A1(rand_b[15]), .B0(n2), .B1(b_in[15]), 
        .Y(b_out[15]) );
  AO22X0P5A12TR U55 ( .A0(testmode), .A1(rand_b[14]), .B0(n2), .B1(b_in[14]), 
        .Y(b_out[14]) );
  AO22X0P5A12TR U56 ( .A0(testmode), .A1(rand_b[13]), .B0(n2), .B1(b_in[13]), 
        .Y(b_out[13]) );
  AO22X0P5A12TR U57 ( .A0(testmode), .A1(rand_b[12]), .B0(n2), .B1(b_in[12]), 
        .Y(b_out[12]) );
  AO22X0P5A12TR U58 ( .A0(testmode), .A1(rand_b[11]), .B0(n2), .B1(b_in[11]), 
        .Y(b_out[11]) );
  AO22X0P5A12TR U59 ( .A0(testmode), .A1(rand_b[10]), .B0(n2), .B1(b_in[10]), 
        .Y(b_out[10]) );
  AO22X0P5A12TR U60 ( .A0(testmode), .A1(rand_b[9]), .B0(n2), .B1(b_in[9]), 
        .Y(b_out[9]) );
  AO22X0P5A12TR U61 ( .A0(testmode), .A1(rand_b[8]), .B0(n2), .B1(b_in[8]), 
        .Y(b_out[8]) );
  AO22X0P5A12TR U62 ( .A0(testmode), .A1(rand_b[7]), .B0(n2), .B1(b_in[7]), 
        .Y(b_out[7]) );
  AO22X0P5A12TR U63 ( .A0(testmode), .A1(rand_b[5]), .B0(n2), .B1(b_in[5]), 
        .Y(b_out[5]) );
  AO22X0P5A12TR U64 ( .A0(testmode), .A1(rand_b[4]), .B0(n2), .B1(b_in[4]), 
        .Y(b_out[4]) );
  AO22X0P5A12TR U65 ( .A0(testmode), .A1(rand_b[3]), .B0(n2), .B1(b_in[3]), 
        .Y(b_out[3]) );
  AO22X0P5A12TR U66 ( .A0(testmode), .A1(rand_b[2]), .B0(n2), .B1(b_in[2]), 
        .Y(b_out[2]) );
  lfsr16_multmode_1 lfsr_a ( .clk(clk), .reset(reset), .out(rand_a) );
  lfsr16_multmode_0 lfsr_b ( .clk(clk), .reset(reset), .out(rand_b) );
endmodule

