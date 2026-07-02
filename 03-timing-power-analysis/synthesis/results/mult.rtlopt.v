/////////////////////////////////////////////////////////////
// Created by: Synopsys Design Compiler(R)
// Version   : S-2021.06-SP5
// Date      : Sat May 10 16:55:18 2025
/////////////////////////////////////////////////////////////


module mult ( CLK, RESET, A, B, RESULT );
  input [15:0] A;
  input [15:0] B;
  output [31:0] RESULT;
  input CLK, RESET;
  wire   N0, N1, N2, N3, N4, N5, N6, N7, N8, N9, N10, N11, N12, N13, N14, N15,
         N16, N17, N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29,
         N30, N31, N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43,
         N44, N45, N46, N47, N48, N49, N50, N51, N52, N53, N54, N55, N56, N57,
         N58, N59, N60, N61, N62, N63, N64, N65, N66, N67, N68, N69, N70, N71,
         N72, N73, N74, N75, N76, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, N152, N153, N154,
         N155, N156, N157, N158, N159, N160, N161, N162, N163, N164, N165,
         N166, N167, N168, N169, N170, N171, N172, N173, N174, N175, N176,
         N177, N178, N179, N180, N181, N182, N183, N184, N185, N186, N187,
         N188, N189, N190, N191, N192, N193, N194, N195, N196, N197, N198,
         N199, N200, N201, N202, N203, N204, N205, N206, N207, N208, N209,
         N210, N211, N212, N213, N214, N215, N216, N217, N218, N219, N220,
         N221, N222, N223, N224, N225, N226, N227, N228, N229, N230, N231,
         N232, N233, N234, N235, N236, N237, N238, N239, N240, N241, N242,
         N243, N244, N245, N246, N247, N248, N249, N250, N251, N252, N253,
         N254, N255, N256, N257, N258;
  wire   [31:0] stage1_a2;
  wire   [31:0] stage2_ab;
  wire   [31:0] stage3_res;
  wire   [31:0] stage4_res;

  \**SEQGEN**  \stage3_res_reg[31]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N194), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[31]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[30]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N193), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[30]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[29]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N192), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[29]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[28]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N191), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[28]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[27]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N190), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[27]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[26]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N189), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[26]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[25]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N188), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[25]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[24]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N187), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[24]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[23]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N186), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[23]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[22]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N185), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[22]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[21]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N184), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[21]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[20]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N183), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[20]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[19]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N182), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[19]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[18]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N181), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[18]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[17]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N180), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[17]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[16]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N179), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[16]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[15]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N178), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[15]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[14]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N177), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[14]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[13]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N176), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[13]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[12]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N175), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[12]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[11]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N174), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[11]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[10]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N173), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage3_res[10]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[9]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N172), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[9]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[8]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N171), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[8]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N170), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[7]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N169), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[6]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N168), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[5]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N167), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[4]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N166), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[3]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N165), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[2]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N164), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[1]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage3_res_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N163), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage3_res[0]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[31]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N226), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[31]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[30]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N225), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[30]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[29]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N224), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[29]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[28]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N223), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[28]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[27]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N222), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[27]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[26]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N221), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[26]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[25]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N220), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[25]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[24]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N219), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[24]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[23]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N218), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[23]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[22]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N217), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[22]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[21]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N216), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[21]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[20]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N215), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[20]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[19]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N214), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[19]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[18]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N213), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[18]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[17]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N212), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[17]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[16]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N211), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[16]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[15]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N210), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[15]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[14]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N209), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[14]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[13]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N208), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[13]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[12]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N207), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[12]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[11]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N206), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[11]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[10]  ( .clear(1'b0), .preset(1'b0), 
        .next_state(N205), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), 
        .Q(stage4_res[10]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[9]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N204), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[9]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[8]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N203), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[8]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N202), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[7]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N201), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[6]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N200), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[5]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N199), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[4]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N198), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[3]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N197), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[2]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N196), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[1]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage4_res_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N195), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage4_res[0]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[31]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N258), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[31]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[30]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N257), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[30]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[29]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N256), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[29]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[28]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N255), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[28]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[27]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N254), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[27]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[26]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N253), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[26]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[25]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N252), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[25]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[24]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N251), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[24]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[23]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N250), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[23]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[22]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N249), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[22]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[21]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N248), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[21]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[20]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N247), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[20]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[19]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N246), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[19]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[18]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N245), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[18]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[17]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N244), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[17]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[16]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N243), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[16]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[15]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N242), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[15]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[14]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N241), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[14]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[13]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N240), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[13]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[12]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N239), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[12]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[11]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N238), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[11]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[10]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N237), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[10]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[9]  ( .clear(1'b0), .preset(1'b0), .next_state(N236), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[9]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[8]  ( .clear(1'b0), .preset(1'b0), .next_state(N235), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[8]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[7]  ( .clear(1'b0), .preset(1'b0), .next_state(N234), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[7]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[6]  ( .clear(1'b0), .preset(1'b0), .next_state(N233), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[6]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[5]  ( .clear(1'b0), .preset(1'b0), .next_state(N232), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[5]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(N231), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[4]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(N230), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[3]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(N229), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[2]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(N228), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[1]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \RESULT_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(N227), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(RESULT[0]), 
        .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), 
        .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[31]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N130), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[31]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[30]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N129), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[30]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[29]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N128), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[29]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[28]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N127), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[28]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[27]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N126), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[27]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[26]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N125), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[26]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[25]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N124), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[25]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[24]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N123), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[24]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[23]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N122), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[23]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[22]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N121), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[22]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[21]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N120), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[21]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[20]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N119), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[20]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[19]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N118), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[19]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[18]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N117), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[18]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[17]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N116), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[17]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[16]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N115), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[16]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[15]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N114), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[15]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[14]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N113), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[14]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[13]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N112), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[13]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[12]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N111), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[12]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[11]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N110), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[11]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[10]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N109), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[10]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[9]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N108), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[9]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[8]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N107), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[8]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N106), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[7]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N105), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[6]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N104), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[5]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N103), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[4]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N102), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N101), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N100), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage1_a2[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage1_a2_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N99), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(stage1_a2[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(1'b0), .synch_enable(
        1'b1) );
  \**SEQGEN**  \stage2_ab_reg[31]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N162), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[31]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[30]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N161), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[30]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[29]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N160), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[29]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[28]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N159), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[28]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[27]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N158), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[27]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[26]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N157), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[26]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[25]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N156), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[25]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[24]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N155), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[24]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[23]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N154), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[23]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[22]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N153), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[22]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[21]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N152), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[21]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[20]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N151), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[20]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[19]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N150), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[19]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[18]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N149), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[18]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[17]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N148), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[17]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[16]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N147), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[16]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[15]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N146), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[15]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[14]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N145), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[14]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[13]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N144), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[13]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[12]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N143), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[12]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[11]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N142), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[11]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[10]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N141), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[10]), .synch_clear(1'b0), .synch_preset(1'b0), 
        .synch_toggle(1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[9]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N140), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[9]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[8]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N139), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[8]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[7]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N138), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[7]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[6]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N137), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[6]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[5]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N136), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[5]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[4]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N135), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[4]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[3]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N134), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[3]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[2]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N133), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[2]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[1]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N132), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[1]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  \**SEQGEN**  \stage2_ab_reg[0]  ( .clear(1'b0), .preset(1'b0), .next_state(
        N131), .clocked_on(CLK), .data_in(1'b0), .enable(1'b0), .Q(
        stage2_ab[0]), .synch_clear(1'b0), .synch_preset(1'b0), .synch_toggle(
        1'b0), .synch_enable(1'b1) );
  MULT_TC_OP mult_26 ( .A(A), .B(A), .Z({N34, N33, N32, N31, N30, N29, N28, 
        N27, N26, N25, N24, N23, N22, N21, N20, N19, N18, N17, N16, N15, N14, 
        N13, N12, N11, N10, N9, N8, N7, N6, N5, N4, N3}) );
  MULT_TC_OP mult_29 ( .A(A), .B(B), .Z({N66, N65, N64, N63, N62, N61, N60, 
        N59, N58, N57, N56, N55, N54, N53, N52, N51, N50, N49, N48, N47, N46, 
        N45, N44, N43, N42, N41, N40, N39, N38, N37, N36, N35}) );
  SUB_TC_OP sub_32 ( .A(stage1_a2), .B(stage2_ab), .Z({N98, N97, N96, N95, N94, 
        N93, N92, N91, N90, N89, N88, N87, N86, N85, N84, N83, N82, N81, N80, 
        N79, N78, N77, N76, N75, N74, N73, N72, N71, N70, N69, N68, N67}) );
  SELECT_OP C170 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA2({N34, N33, N32, N31, N30, N29, N28, N27, N26, N25, N24, N23, N22, 
        N21, N20, N19, N18, N17, N16, N15, N14, N13, N12, N11, N10, N9, N8, N7, 
        N6, N5, N4, N3}), .CONTROL1(N0), .CONTROL2(N1), .Z({N130, N129, N128, 
        N127, N126, N125, N124, N123, N122, N121, N120, N119, N118, N117, N116, 
        N115, N114, N113, N112, N111, N110, N109, N108, N107, N106, N105, N104, 
        N103, N102, N101, N100, N99}) );
  GTECH_BUF B_0 ( .A(RESET), .Z(N0) );
  GTECH_BUF B_1 ( .A(N2), .Z(N1) );
  SELECT_OP C171 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA2({N66, N65, N64, N63, N62, N61, N60, N59, N58, N57, N56, N55, N54, 
        N53, N52, N51, N50, N49, N48, N47, N46, N45, N44, N43, N42, N41, N40, 
        N39, N38, N37, N36, N35}), .CONTROL1(N0), .CONTROL2(N1), .Z({N162, 
        N161, N160, N159, N158, N157, N156, N155, N154, N153, N152, N151, N150, 
        N149, N148, N147, N146, N145, N144, N143, N142, N141, N140, N139, N138, 
        N137, N136, N135, N134, N133, N132, N131}) );
  SELECT_OP C172 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA2({N98, N97, N96, N95, N94, N93, N92, N91, N90, N89, N88, N87, N86, 
        N85, N84, N83, N82, N81, N80, N79, N78, N77, N76, N75, N74, N73, N72, 
        N71, N70, N69, N68, N67}), .CONTROL1(N0), .CONTROL2(N1), .Z({N194, 
        N193, N192, N191, N190, N189, N188, N187, N186, N185, N184, N183, N182, 
        N181, N180, N179, N178, N177, N176, N175, N174, N173, N172, N171, N170, 
        N169, N168, N167, N166, N165, N164, N163}) );
  SELECT_OP C173 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA2(stage3_res), .CONTROL1(N0), .CONTROL2(N1), .Z({N226, N225, N224, 
        N223, N222, N221, N220, N219, N218, N217, N216, N215, N214, N213, N212, 
        N211, N210, N209, N208, N207, N206, N205, N204, N203, N202, N201, N200, 
        N199, N198, N197, N196, N195}) );
  SELECT_OP C174 ( .DATA1({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .DATA2(stage4_res), .CONTROL1(N0), .CONTROL2(N1), .Z({N258, N257, N256, 
        N255, N254, N253, N252, N251, N250, N249, N248, N247, N246, N245, N244, 
        N243, N242, N241, N240, N239, N238, N237, N236, N235, N234, N233, N232, 
        N231, N230, N229, N228, N227}) );
  GTECH_NOT I_0 ( .A(RESET), .Z(N2) );
  GTECH_BUF B_2 ( .A(N2) );
endmodule

