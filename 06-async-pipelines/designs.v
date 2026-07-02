`timescale 1ns/1ps

//////////////////////////////////////////////////////////////
///////////////////////  Library Cells ///////////////////////
//////////////////////////////////////////////////////////////

// LHS controller
module LHS(go_l, rst, out, in);
  output rst, out;
  input  go_l, in;

  assign rst = ~go_l;
  assign #1 out = go_l & ~in;
endmodule

// RHS controller
module RHS(go_r, out, in);
  output out;
  input  in, go_r;

  assign #1 out = go_r & in;
endmodule

// Structural C-element
module C_ELEMENT (a, b, c);
  input  a, b;
  output c;
  wire ab, ac, bc;

  NAND2X1A12TR n0 (.A(a), .B(b), .Y(ab));
  NAND2X1A12TR n1 (.A(a), .B(c), .Y(ac));
  NAND2X1A12TR n2 (.A(b), .B(c), .Y(bc));
  NAND3X1A12TR n3 (.A(ab), .B(ac), .C(bc), .Y(c));
endmodule

// LC_C: Micropipeline-style controller
module LC_C (lr, la, rr, ra, rst);
  input  lr, ra, rst;
  output la, rr;

  wire ra_, rst_;

  assign rr = la;
  NOR2X1A12TR n0 (.A(ra), .B(rst), .Y(ra_));
  C_ELEMENT c0 (.a(lr), .b(ra_), .c(la));
endmodule

// LC_BM: Burst-mode controller
module LC_BM (lr, la, rr, ra, rst);
  input  lr, ra, rst;
  output la, rr;

  wire la_, rr_, ra_, y_, y;

  INVX1A12TR lc0 (.A(ra), .Y(ra_));
  AOI32X1A12TR lc1 (.A0(lr), .A1(ra_), .A2(y_), .B0(lr), .B1(la), .Y(la_));
  NOR2X1A12TR  lc2 (.A(la_), .B(rst), .Y(la));
  AOI32X1A12TR lc3 (.A0(ra_), .A1(lr), .A2(y_), .B0(ra_), .B1(rr), .Y(rr_));
  NOR2X1A12TR  lc4 (.A(rr_), .B(rst), .Y(rr));
  C_ELEMENT    lc5 (.a(la), .b(rr), .c(y));
  INVX1A12TR   lc6 (.A(y), .Y(y_));
endmodule

//////////////////////////////////////////////////////////////
///////////////////////  Delay Modules  //////////////////////
//////////////////////////////////////////////////////////////

module DELAY1(input in, output out); assign #1 out = in; endmodule
module DELAY3(input in, output out); assign #3 out = in; endmodule
module DELAY5(input in, output out); assign #5 out = in; endmodule

//////////////////////////////////////////////////////////////
/////////////////////  Pipeline Designs  /////////////////////
//////////////////////////////////////////////////////////////

// 1. Homogeneous LC_BM (No Delay)
module pipeline_bm(go_l, go_r);
  input go_l, go_r;
  wire lr, la, r1, a1, r2, a2, r3, a3, rr, ra, rst;

  LHS lhs (.go_l(go_l), .rst(rst), .out(lr), .in(la));
  LC_BM p0 (.lr(lr), .la(la), .rr(r1), .ra(a1), .rst(rst));
  LC_BM p1 (.lr(r1), .la(a1), .rr(r2), .ra(a2), .rst(rst));
  LC_BM p2 (.lr(r2), .la(a2), .rr(r3), .ra(a3), .rst(rst));
  LC_BM p3 (.lr(r3), .la(a3), .rr(rr), .ra(ra), .rst(rst));
  RHS rhs (.go_r(go_r), .in(rr), .out(ra));
endmodule

// 2. Homogeneous LC_C (No Delay)
module pipeline_c(go_l, go_r);
  input go_l, go_r;
  wire lr, la, r1, a1, r2, a2, r3, a3, rr, ra, rst;

  LHS lhs (.go_l(go_l), .rst(rst), .out(lr), .in(la));
  LC_C p0 (.lr(lr), .la(la), .rr(r1), .ra(a1), .rst(rst));
  LC_C p1 (.lr(r1), .la(a1), .rr(r2), .ra(a2), .rst(rst));
  LC_C p2 (.lr(r2), .la(a2), .rr(r3), .ra(a3), .rst(rst));
  LC_C p3 (.lr(r3), .la(a3), .rr(rr), .ra(ra), .rst(rst));
  RHS rhs (.go_r(go_r), .in(rr), .out(ra));
endmodule

// 3. Mixed LC_BM and LC_C (No Delay)
module pipeline_mixed(go_l, go_r);
  input go_l, go_r;
  wire lr, la, r1, a1, r2, a2, r3, a3, rr, ra, rst;

  LHS lhs (.go_l(go_l), .rst(rst), .out(lr), .in(la));
  LC_BM p0 (.lr(lr), .la(la), .rr(r1), .ra(a1), .rst(rst));
  LC_C  p1 (.lr(r1), .la(a1), .rr(r2), .ra(a2), .rst(rst));
  LC_BM p2 (.lr(r2), .la(a2), .rr(r3), .ra(a3), .rst(rst));
  LC_C  p3 (.lr(r3), .la(a3), .rr(rr), .ra(ra), .rst(rst));
  RHS rhs (.go_r(go_r), .in(rr), .out(ra));
endmodule

// 4. LC_BM with 3x DELAY3
module pipeline_bm_d3(go_l, go_r);
  input go_l, go_r;
  wire lr, la, d1, d2, d3, r1, a1, r2, a2, r3, a3, rr, ra, rst;

  LHS lhs (.go_l(go_l), .rst(rst), .out(lr), .in(la));
  LC_BM p0 (.lr(lr), .la(la), .rr(d1), .ra(a1), .rst(rst)); DELAY3 delay1 (.in(d1), .out(r1));
  LC_BM p1 (.lr(r1), .la(a1), .rr(d2), .ra(a2), .rst(rst)); DELAY3 delay2 (.in(d2), .out(r2));
  LC_BM p2 (.lr(r2), .la(a2), .rr(d3), .ra(a3), .rst(rst)); DELAY3 delay3 (.in(d3), .out(r3));
  LC_BM p3 (.lr(r3), .la(a3), .rr(rr), .ra(ra), .rst(rst));
  RHS rhs (.go_r(go_r), .in(rr), .out(ra));
endmodule

// 5. LC_C with 3x DELAY3
module pipeline_c_d3(go_l, go_r);
  input go_l, go_r;
  wire lr, la, d1, d2, d3, r1, a1, r2, a2, r3, a3, rr, ra, rst;

  LHS lhs (.go_l(go_l), .rst(rst), .out(lr), .in(la));
  LC_C p0 (.lr(lr), .la(la), .rr(d1), .ra(a1), .rst(rst)); DELAY3 delay1 (.in(d1), .out(r1));
  LC_C p1 (.lr(r1), .la(a1), .rr(d2), .ra(a2), .rst(rst)); DELAY3 delay2 (.in(d2), .out(r2));
  LC_C p2 (.lr(r2), .la(a2), .rr(d3), .ra(a3), .rst(rst)); DELAY3 delay3 (.in(d3), .out(r3));
  LC_C p3 (.lr(r3), .la(a3), .rr(rr), .ra(ra), .rst(rst));
  RHS rhs (.go_r(go_r), .in(rr), .out(ra));
endmodule

// 6. Mixed pipeline with DELAY1, DELAY5, DELAY3
module pipeline_mixed_d(go_l, go_r);
  input go_l, go_r;
  wire lr, la, d1, d2, d3, r1, a1, r2, a2, r3, a3, rr, ra, rst;

  LHS lhs (.go_l(go_l), .rst(rst), .out(lr), .in(la));
  LC_C  p0 (.lr(lr), .la(la), .rr(d1), .ra(a1), .rst(rst)); DELAY1 delay1 (.in(d1), .out(r1));
  LC_BM p1 (.lr(r1), .la(a1), .rr(d2), .ra(a2), .rst(rst)); DELAY5 delay2 (.in(d2), .out(r2));
  LC_C  p2 (.lr(r2), .la(a2), .rr(d3), .ra(a3), .rst(rst)); DELAY3 delay3 (.in(d3), .out(r3));
  LC_BM p3 (.lr(r3), .la(a3), .rr(rr), .ra(ra), .rst(rst));
  RHS rhs (.go_r(go_r), .in(rr), .out(ra));
endmodule
