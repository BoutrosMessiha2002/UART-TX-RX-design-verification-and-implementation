/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Mon Sep  8 23:45:18 2025
/////////////////////////////////////////////////////////////


module mux2to1_1 ( A, B, sel, out );
  input A, B, sel;
  output out;


  MUX21X1 U1 ( .IN1(A), .IN2(B), .S(sel), .Q(out) );
endmodule


module mux2to1_2 ( A, B, sel, out );
  input A, B, sel;
  output out;


  MUX21X1 U1 ( .IN1(A), .IN2(B), .S(sel), .Q(out) );
endmodule


module mux2to1_0 ( A, B, sel, out );
  input A, B, sel;
  output out;


  MUX21X1 U1 ( .IN1(A), .IN2(B), .S(sel), .Q(out) );
endmodule


module TX_FSM_test_1 ( ser_done, PAR_EN, Data_Valid, CLK, RST, ser_en, busy, 
        mux_sel, test_si, test_so, test_se );
  output [1:0] mux_sel;
  input ser_done, PAR_EN, Data_Valid, CLK, RST, test_si, test_se;
  output ser_en, busy, test_so;
  wire   n5, n7, n8, n9, n10, n11, n1, n2, n3, n4, n6, n12, n13, n14, n15, n16,
         n19, n20, n21, n22, n23;
  wire   [2:0] current_state;
  wire   [2:0] next_state;
  assign test_so = n4;

  AO221X1 U3 ( .IN1(n15), .IN2(n23), .IN3(n5), .IN4(n12), .IN5(
        current_state[2]), .Q(mux_sel[0]) );
  OR3X1 U4 ( .IN1(n22), .IN2(n6), .IN3(n12), .Q(n10) );
  NAND3X1 U5 ( .IN1(current_state[1]), .IN2(n5), .IN3(n6), .QN(n9) );
  INVX0 U6 ( .INP(n2), .ZN(n1) );
  INVX0 U7 ( .INP(RST), .ZN(n2) );
  INVX0 U8 ( .INP(n2), .ZN(n3) );
  INVX0 U9 ( .INP(n4), .ZN(n6) );
  INVX0 U10 ( .INP(ser_en), .ZN(n14) );
  NOR2X0 U11 ( .IN1(n16), .IN2(n15), .QN(ser_en) );
  INVX0 U12 ( .INP(n11), .ZN(n16) );
  INVX0 U13 ( .INP(n8), .ZN(n15) );
  NAND2X0 U14 ( .IN1(n14), .IN2(n7), .QN(mux_sel[1]) );
  NAND2X0 U15 ( .IN1(n7), .IN2(n13), .QN(busy) );
  INVX0 U16 ( .INP(next_state[0]), .ZN(n13) );
  NOR2X0 U17 ( .IN1(n7), .IN2(n8), .QN(next_state[2]) );
  NOR2X0 U18 ( .IN1(n5), .IN2(current_state[2]), .QN(n11) );
  NAND2X1 U19 ( .IN1(ser_done), .IN2(current_state[1]), .QN(n8) );
  NAND2X0 U20 ( .IN1(n14), .IN2(n10), .QN(next_state[0]) );
  NAND2X0 U21 ( .IN1(n16), .IN2(n9), .QN(next_state[1]) );
  NAND2X0 U22 ( .IN1(PAR_EN), .IN2(n11), .QN(n7) );
  INVX0 U23 ( .INP(Data_Valid), .ZN(n12) );
  SDFFARX1 \current_state_reg[0]  ( .D(next_state[0]), .SI(test_si), .SE(
        test_se), .CLK(CLK), .RSTB(RST), .Q(current_state[0]), .QN(n5) );
  SDFFARX1 \current_state_reg[2]  ( .D(next_state[2]), .SI(n19), .SE(n20), 
        .CLK(CLK), .RSTB(n3), .Q(current_state[2]), .QN(n4) );
  SDFFARX1 \current_state_reg[1]  ( .D(next_state[1]), .SI(n22), .SE(n20), 
        .CLK(CLK), .RSTB(n1), .Q(current_state[1]), .QN(n19) );
  NBUFFX4 U24 ( .INP(test_se), .Z(n20) );
  INVX0 U25 ( .INP(current_state[0]), .ZN(n21) );
  INVX0 U26 ( .INP(n21), .ZN(n22) );
  INVX0 U27 ( .INP(n21), .ZN(n23) );
endmodule


module Parity_calc_test_1 ( P_DATA, Data_Valid, PAR_TYP, PAR_EN, CLK, RST, 
        par_bit, busy, test_si2, test_si1, test_so2, test_so1, test_se );
  input [7:0] P_DATA;
  input Data_Valid, PAR_TYP, PAR_EN, CLK, RST, busy, test_si2, test_si1,
         test_se;
  output par_bit, test_so2, test_so1;
  wire   n2, n3, n4, n5, n6, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n24, n1, n7, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n47, n49, n50, n51, n52, n54, n55, n56, n57, n58, n59, n60, n61;

  AO22X1 U2 ( .IN1(par_bit), .IN2(n43), .IN3(PAR_EN), .IN4(n2), .Q(n16) );
  XOR3X1 U3 ( .IN1(n3), .IN2(n4), .IN3(PAR_TYP), .Q(n2) );
  XOR3X1 U4 ( .IN1(n14), .IN2(n15), .IN3(n5), .Q(n4) );
  XOR2X1 U5 ( .IN1(n12), .IN2(n13), .Q(n5) );
  XOR3X1 U6 ( .IN1(n10), .IN2(n11), .IN3(n6), .Q(n3) );
  XOR2X1 U7 ( .IN1(n8), .IN2(n9), .Q(n6) );
  AO22X1 U9 ( .IN1(P_DATA[0]), .IN2(n37), .IN3(n8), .IN4(n42), .Q(n17) );
  AO22X1 U10 ( .IN1(P_DATA[1]), .IN2(n37), .IN3(n9), .IN4(n42), .Q(n18) );
  AO22X1 U11 ( .IN1(P_DATA[2]), .IN2(n37), .IN3(n10), .IN4(n40), .Q(n19) );
  AO22X1 U12 ( .IN1(P_DATA[3]), .IN2(n38), .IN3(n11), .IN4(n41), .Q(n20) );
  AO22X1 U13 ( .IN1(P_DATA[4]), .IN2(n38), .IN3(n12), .IN4(n35), .Q(n21) );
  AO22X1 U14 ( .IN1(P_DATA[5]), .IN2(n38), .IN3(n13), .IN4(n42), .Q(n22) );
  AO22X1 U15 ( .IN1(P_DATA[6]), .IN2(n39), .IN3(n14), .IN4(n35), .Q(n23) );
  AO22X1 U16 ( .IN1(P_DATA[7]), .IN2(n39), .IN3(n15), .IN4(n35), .Q(n24) );
  DELLN1X2 U8 ( .INP(n7), .Z(n34) );
  INVX0 U17 ( .INP(RST), .ZN(n1) );
  INVX0 U18 ( .INP(n1), .ZN(n7) );
  INVX0 U19 ( .INP(n1), .ZN(n25) );
  INVX0 U20 ( .INP(n28), .ZN(n26) );
  INVX0 U21 ( .INP(n31), .ZN(n27) );
  INVX0 U22 ( .INP(n34), .ZN(n28) );
  INVX0 U23 ( .INP(n28), .ZN(n29) );
  INVX0 U24 ( .INP(n28), .ZN(n30) );
  INVX0 U25 ( .INP(n34), .ZN(n31) );
  INVX0 U26 ( .INP(n31), .ZN(n32) );
  INVX0 U27 ( .INP(n31), .ZN(n33) );
  INVX0 U28 ( .INP(PAR_EN), .ZN(n43) );
  INVX0 U29 ( .INP(n36), .ZN(n35) );
  INVX0 U30 ( .INP(n41), .ZN(n36) );
  INVX0 U31 ( .INP(n41), .ZN(n37) );
  INVX0 U32 ( .INP(n40), .ZN(n38) );
  INVX0 U33 ( .INP(n40), .ZN(n39) );
  INVX0 U34 ( .INP(Data_Valid), .ZN(n40) );
  INVX0 U35 ( .INP(Data_Valid), .ZN(n41) );
  INVX0 U36 ( .INP(Data_Valid), .ZN(n42) );
  SDFFARX1 par_bit_reg ( .D(n16), .SI(test_si1), .SE(n57), .CLK(CLK), .RSTB(
        n30), .Q(par_bit), .QN(n55) );
  SDFFARX1 \par_data_reg[0]  ( .D(n17), .SI(n55), .SE(n60), .CLK(CLK), .RSTB(
        n26), .Q(n8), .QN(n54) );
  SDFFARX1 \par_data_reg[3]  ( .D(n20), .SI(n52), .SE(n56), .CLK(CLK), .RSTB(
        n33), .Q(n11), .QN(test_so1) );
  SDFFARX1 \par_data_reg[2]  ( .D(n19), .SI(n47), .SE(n61), .CLK(CLK), .RSTB(
        n32), .Q(n10), .QN(n52) );
  SDFFARX1 \par_data_reg[6]  ( .D(n23), .SI(n49), .SE(test_se), .CLK(CLK), 
        .RSTB(n27), .Q(n14), .QN(n51) );
  SDFFARX1 \par_data_reg[4]  ( .D(n21), .SI(test_si2), .SE(n56), .CLK(CLK), 
        .RSTB(n29), .Q(n12), .QN(n50) );
  SDFFARX1 \par_data_reg[5]  ( .D(n22), .SI(n50), .SE(n60), .CLK(CLK), .RSTB(
        RST), .Q(n13), .QN(n49) );
  SDFFARX1 \par_data_reg[7]  ( .D(n24), .SI(n51), .SE(n61), .CLK(CLK), .RSTB(
        n7), .Q(n15), .QN(test_so2) );
  SDFFARX1 \par_data_reg[1]  ( .D(n18), .SI(n54), .SE(n57), .CLK(CLK), .RSTB(
        n25), .Q(n9), .QN(n47) );
  DELLN2X2 U37 ( .INP(n58), .Z(n59) );
  INVX0 U38 ( .INP(n59), .ZN(n56) );
  INVX0 U39 ( .INP(n59), .ZN(n57) );
  INVX0 U40 ( .INP(test_se), .ZN(n58) );
  INVX0 U41 ( .INP(n58), .ZN(n60) );
  INVX0 U42 ( .INP(n58), .ZN(n61) );
endmodule


module MUX_test_1 ( mux_sel, ser_data, par_bit, CLK, RST, TX_OUT, test_si, 
        test_se );
  input [1:0] mux_sel;
  input ser_data, par_bit, CLK, RST, test_si, test_se;
  output TX_OUT;
  wire   mux_out, n3, n4, n1, n2;

  NAND3X0 U6 ( .IN1(mux_sel[1]), .IN2(n1), .IN3(ser_data), .QN(n4) );
  AO21X1 U7 ( .IN1(n2), .IN2(mux_sel[1]), .IN3(n1), .Q(n3) );
  NAND2X1 U3 ( .IN1(n3), .IN2(n4), .QN(mux_out) );
  INVX0 U4 ( .INP(mux_sel[0]), .ZN(n1) );
  INVX0 U5 ( .INP(par_bit), .ZN(n2) );
  SDFFARX1 TX_OUT_reg ( .D(mux_out), .SI(test_si), .SE(test_se), .CLK(CLK), 
        .RSTB(RST), .Q(TX_OUT) );
endmodule


module Serializer_test_1 ( P_DATA, Data_Valid, ser_en, CLK, RST, ser_done, 
        ser_data, test_si, test_se );
  input [7:0] P_DATA;
  input Data_Valid, ser_en, CLK, RST, test_si, test_se;
  output ser_done, ser_data;
  wire   N2, N3, N11, N12, N13, N14, N15, N16, N18, n5, n6, n7, n8, n9, n10,
         n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23,
         \add_35/carry[4] , \add_35/carry[3] , \add_35/carry[2] , n1, n2, n3,
         n4, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64,
         n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78,
         n79, n80, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94,
         n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106,
         n107, n108;
  wire   [4:0] count;
  wire   [7:0] data;

  AO22X1 U10 ( .IN1(P_DATA[0]), .IN2(n61), .IN3(data[0]), .IN4(n64), .Q(n10)
         );
  AO22X1 U11 ( .IN1(P_DATA[1]), .IN2(n61), .IN3(data[1]), .IN4(n65), .Q(n11)
         );
  AO22X1 U12 ( .IN1(P_DATA[2]), .IN2(n59), .IN3(data[2]), .IN4(n65), .Q(n12)
         );
  AO22X1 U13 ( .IN1(P_DATA[3]), .IN2(n59), .IN3(data[3]), .IN4(n66), .Q(n13)
         );
  AO22X1 U14 ( .IN1(P_DATA[4]), .IN2(n59), .IN3(data[4]), .IN4(n66), .Q(n14)
         );
  AO22X1 U15 ( .IN1(P_DATA[5]), .IN2(n60), .IN3(data[5]), .IN4(n67), .Q(n15)
         );
  AO22X1 U16 ( .IN1(P_DATA[6]), .IN2(n60), .IN3(data[6]), .IN4(n67), .Q(n16)
         );
  AO22X1 U17 ( .IN1(P_DATA[7]), .IN2(n60), .IN3(data[7]), .IN4(n67), .Q(n17)
         );
  AO222X1 U18 ( .IN1(P_DATA[0]), .IN2(n58), .IN3(N11), .IN4(n47), .IN5(
        ser_data), .IN6(n6), .Q(n18) );
  AO22X1 U21 ( .IN1(N15), .IN2(n46), .IN3(n3), .IN4(n6), .Q(n21) );
  AO221X1 U23 ( .IN1(N12), .IN2(n46), .IN3(n4), .IN4(n8), .IN5(n58), .Q(n23)
         );
  NAND4X0 U24 ( .IN1(count[3]), .IN2(n49), .IN3(n9), .IN4(n80), .QN(n7) );
  HADDX1 \add_35/U1_1_2  ( .A0(n48), .B0(\add_35/carry[2] ), .C1(
        \add_35/carry[3] ), .SO(N14) );
  HADDX1 \add_35/U1_1_3  ( .A0(\add_35/carry[3] ), .B0(count[3]), .C1(
        \add_35/carry[4] ), .SO(N15) );
  AO22X1 U3 ( .IN1(data[7]), .IN2(n107), .IN3(data[6]), .IN4(N12), .Q(n74) );
  AO22X1 U4 ( .IN1(data[5]), .IN2(n43), .IN3(data[4]), .IN4(N12), .Q(n73) );
  AO22X1 U5 ( .IN1(data[3]), .IN2(n108), .IN3(data[2]), .IN4(n44), .Q(n76) );
  AO22X1 U6 ( .IN1(data[1]), .IN2(n107), .IN3(data[0]), .IN4(n44), .Q(n75) );
  HADDX1 U7 ( .A0(n2), .B0(n50), .C1(\add_35/carry[2] ), .SO(N13) );
  AND2X1 U8 ( .IN1(N16), .IN2(n47), .Q(n22) );
  AND2X1 U9 ( .IN1(N14), .IN2(n46), .Q(n20) );
  AO22X2 U19 ( .IN1(n76), .IN2(n2), .IN3(n75), .IN4(n80), .Q(n77) );
  AO22X2 U20 ( .IN1(N2), .IN2(n74), .IN3(n73), .IN4(n80), .Q(n78) );
  INVX0 U22 ( .INP(N2), .ZN(n1) );
  INVX0 U25 ( .INP(n1), .ZN(n2) );
  INVX0 U26 ( .INP(n7), .ZN(n3) );
  INVX0 U27 ( .INP(n3), .ZN(n4) );
  INVX0 U28 ( .INP(n52), .ZN(n24) );
  INVX0 U29 ( .INP(n24), .ZN(n25) );
  INVX0 U30 ( .INP(n24), .ZN(n26) );
  INVX0 U31 ( .INP(n53), .ZN(n27) );
  INVX0 U32 ( .INP(n27), .ZN(n28) );
  INVX0 U33 ( .INP(n27), .ZN(n29) );
  INVX0 U34 ( .INP(n27), .ZN(n30) );
  INVX0 U35 ( .INP(n53), .ZN(n31) );
  INVX0 U36 ( .INP(n31), .ZN(n32) );
  INVX0 U37 ( .INP(n31), .ZN(n33) );
  INVX0 U38 ( .INP(n31), .ZN(n34) );
  INVX0 U39 ( .INP(n54), .ZN(n35) );
  INVX0 U40 ( .INP(n35), .ZN(n36) );
  INVX0 U41 ( .INP(n35), .ZN(n37) );
  INVX0 U42 ( .INP(n35), .ZN(n38) );
  INVX0 U43 ( .INP(n54), .ZN(n39) );
  INVX0 U44 ( .INP(n39), .ZN(n40) );
  INVX0 U45 ( .INP(n39), .ZN(n41) );
  INVX0 U46 ( .INP(n39), .ZN(n42) );
  INVX0 U47 ( .INP(n49), .ZN(n43) );
  INVX0 U48 ( .INP(n43), .ZN(n44) );
  AND2X1 U49 ( .IN1(N13), .IN2(n47), .Q(n19) );
  OR2X1 U50 ( .IN1(n8), .IN2(n56), .Q(n5) );
  INVX0 U51 ( .INP(n5), .ZN(n45) );
  INVX0 U52 ( .INP(n5), .ZN(n46) );
  INVX0 U53 ( .INP(n5), .ZN(n47) );
  INVX0 U54 ( .INP(n79), .ZN(n48) );
  INVX0 U55 ( .INP(n44), .ZN(n50) );
  NBUFFX2 U56 ( .INP(n55), .Z(n52) );
  NOR2X0 U57 ( .IN1(n57), .IN2(n45), .QN(n6) );
  NBUFFX2 U58 ( .INP(RST), .Z(n55) );
  NAND2X0 U59 ( .IN1(ser_en), .IN2(n4), .QN(n8) );
  NOR2X0 U60 ( .IN1(n57), .IN2(n7), .QN(N18) );
  NOR2X0 U61 ( .IN1(count[4]), .IN2(N3), .QN(n9) );
  INVX0 U62 ( .INP(n50), .ZN(N12) );
  DELLN1X2 U63 ( .INP(n55), .Z(n53) );
  DELLN1X2 U64 ( .INP(RST), .Z(n54) );
  INVX0 U65 ( .INP(n64), .ZN(n56) );
  INVX0 U66 ( .INP(n72), .ZN(n57) );
  INVX0 U67 ( .INP(n63), .ZN(n58) );
  INVX0 U68 ( .INP(n63), .ZN(n59) );
  INVX0 U69 ( .INP(n62), .ZN(n60) );
  INVX0 U70 ( .INP(n62), .ZN(n61) );
  INVX0 U71 ( .INP(n70), .ZN(n62) );
  INVX0 U72 ( .INP(n70), .ZN(n63) );
  INVX0 U73 ( .INP(n69), .ZN(n64) );
  INVX0 U74 ( .INP(n68), .ZN(n65) );
  INVX0 U75 ( .INP(n68), .ZN(n66) );
  INVX0 U76 ( .INP(n68), .ZN(n67) );
  INVX0 U77 ( .INP(n72), .ZN(n68) );
  INVX0 U78 ( .INP(n71), .ZN(n69) );
  INVX0 U79 ( .INP(n71), .ZN(n70) );
  INVX0 U80 ( .INP(Data_Valid), .ZN(n71) );
  INVX0 U81 ( .INP(Data_Valid), .ZN(n72) );
  XOR2X1 U82 ( .IN1(\add_35/carry[4] ), .IN2(count[4]), .Q(N16) );
  AO22X1 U83 ( .IN1(n48), .IN2(n78), .IN3(n77), .IN4(n79), .Q(N11) );
  SDFFARX1 \count_reg[1]  ( .D(n19), .SI(n108), .SE(n100), .CLK(CLK), .RSTB(
        n32), .Q(N2), .QN(n80) );
  SDFFARX1 ser_done_reg ( .D(N18), .SI(n83), .SE(n104), .CLK(CLK), .RSTB(n40), 
        .Q(ser_done) );
  SDFFARX1 \data_reg[0]  ( .D(n10), .SI(n84), .SE(n102), .CLK(CLK), .RSTB(n42), 
        .Q(data[0]), .QN(n93) );
  SDFFARX1 \data_reg[1]  ( .D(n11), .SI(n93), .SE(n103), .CLK(CLK), .RSTB(n41), 
        .Q(data[1]), .QN(n92) );
  SDFFARX1 \data_reg[7]  ( .D(n17), .SI(n90), .SE(n96), .CLK(CLK), .RSTB(n28), 
        .Q(data[7]), .QN(n91) );
  SDFFARX1 \data_reg[6]  ( .D(n16), .SI(n89), .SE(n99), .CLK(CLK), .RSTB(n30), 
        .Q(data[6]), .QN(n90) );
  SDFFARX1 \data_reg[5]  ( .D(n15), .SI(n88), .SE(n104), .CLK(CLK), .RSTB(n29), 
        .Q(data[5]), .QN(n89) );
  SDFFARX1 \data_reg[4]  ( .D(n14), .SI(n87), .SE(n105), .CLK(CLK), .RSTB(n36), 
        .Q(data[4]), .QN(n88) );
  SDFFARX1 \data_reg[3]  ( .D(n13), .SI(n86), .SE(n103), .CLK(CLK), .RSTB(n38), 
        .Q(data[3]), .QN(n87) );
  SDFFARX1 \data_reg[2]  ( .D(n12), .SI(n92), .SE(n95), .CLK(CLK), .RSTB(n37), 
        .Q(data[2]), .QN(n86) );
  SDFFARX1 \count_reg[3]  ( .D(n21), .SI(n79), .SE(n102), .CLK(CLK), .RSTB(n26), .Q(count[3]), .QN(n85) );
  SDFFARX1 \count_reg[2]  ( .D(n20), .SI(N2), .SE(n96), .CLK(CLK), .RSTB(n34), 
        .Q(N3), .QN(n79) );
  SDFFARX1 \count_reg[4]  ( .D(n22), .SI(n85), .SE(n100), .CLK(CLK), .RSTB(n33), .Q(count[4]), .QN(n84) );
  SDFFARX1 ser_data_reg ( .D(n18), .SI(n91), .SE(n99), .CLK(CLK), .RSTB(n25), 
        .Q(ser_data), .QN(n83) );
  SDFFASX2 \count_reg[0]  ( .D(n23), .SI(test_si), .SE(n95), .CLK(CLK), .SETB(
        n52), .Q(n51), .QN(n49) );
  INVX0 U84 ( .INP(n101), .ZN(n94) );
  INVX0 U85 ( .INP(n94), .ZN(n95) );
  NBUFFX4 U86 ( .INP(n105), .Z(n96) );
  NBUFFX4 U87 ( .INP(test_se), .Z(n101) );
  INVX0 U88 ( .INP(n101), .ZN(n97) );
  INVX0 U89 ( .INP(n101), .ZN(n98) );
  INVX0 U90 ( .INP(n97), .ZN(n99) );
  INVX0 U91 ( .INP(n97), .ZN(n100) );
  INVX0 U92 ( .INP(n98), .ZN(n102) );
  INVX0 U93 ( .INP(n98), .ZN(n103) );
  INVX0 U94 ( .INP(n98), .ZN(n104) );
  INVX0 U95 ( .INP(n97), .ZN(n105) );
  INVX0 U96 ( .INP(n51), .ZN(n106) );
  INVX0 U97 ( .INP(n106), .ZN(n107) );
  INVX0 U98 ( .INP(n106), .ZN(n108) );
endmodule


module UART_TX_top_test_1 ( P_DATA, PAR_EN, Data_Valid, PAR_TYP, CLK, RST, 
        TX_OUT, busy, test_si2, test_si1, test_so1, test_se );
  input [7:0] P_DATA;
  input PAR_EN, Data_Valid, PAR_TYP, CLK, RST, test_si2, test_si1, test_se;
  output TX_OUT, busy, test_so1;
  wire   ser_en, ser_done, ser_data, par_bit, n1, n2, n3, n4, n5, n6, n7, n9,
         n10, n11, n14, n15, n16, n17;
  wire   [1:0] mux_sel;
  assign test_so1 = ser_done;

  TX_FSM_test_1 U_FSM ( .ser_done(ser_done), .PAR_EN(PAR_EN), .Data_Valid(
        Data_Valid), .CLK(CLK), .RST(n1), .ser_en(ser_en), .busy(busy), 
        .mux_sel(mux_sel), .test_si(test_si1), .test_so(n11), .test_se(n16) );
  MUX_test_1 U_MUX ( .mux_sel(mux_sel), .ser_data(ser_data), .par_bit(par_bit), 
        .CLK(CLK), .RST(n4), .TX_OUT(TX_OUT), .test_si(n10), .test_se(n15) );
  Parity_calc_test_1 U_PARITY_CALC ( .P_DATA(P_DATA), .Data_Valid(n6), 
        .PAR_TYP(PAR_TYP), .PAR_EN(PAR_EN), .CLK(CLK), .RST(n2), .par_bit(
        par_bit), .busy(busy), .test_si2(test_si2), .test_si1(n11), .test_so2(
        n9), .test_so1(n10), .test_se(n17) );
  Serializer_test_1 U_SERIALIZER ( .P_DATA(P_DATA), .Data_Valid(n7), .ser_en(
        ser_en), .CLK(CLK), .RST(n5), .ser_done(ser_done), .ser_data(ser_data), 
        .test_si(n9), .test_se(n15) );
  INVX0 U1 ( .INP(n3), .ZN(n1) );
  INVX0 U2 ( .INP(RST), .ZN(n3) );
  INVX0 U3 ( .INP(n3), .ZN(n2) );
  DELLN1X2 U4 ( .INP(RST), .Z(n4) );
  DELLN1X2 U5 ( .INP(RST), .Z(n5) );
  DELLN1X2 U6 ( .INP(Data_Valid), .Z(n6) );
  DELLN1X2 U7 ( .INP(Data_Valid), .Z(n7) );
  INVX0 U8 ( .INP(test_se), .ZN(n14) );
  INVX0 U9 ( .INP(n14), .ZN(n15) );
  INVX0 U10 ( .INP(n14), .ZN(n16) );
  INVX0 U11 ( .INP(n14), .ZN(n17) );
endmodule


module strt_check ( strt_chk_en, sampled_bit, strt_glitch, CLK, RST );
  input strt_chk_en, sampled_bit, CLK, RST;
  output strt_glitch;


  AND2X1 U2 ( .IN1(strt_chk_en), .IN2(sampled_bit), .Q(strt_glitch) );
endmodule


module stop_check ( stp_chk_en, sampled_bit, stp_err, CLK, RST );
  input stp_chk_en, sampled_bit, CLK, RST;
  output stp_err;
  wire   n1;

  NOR2X0 U2 ( .IN1(sampled_bit), .IN2(n1), .QN(stp_err) );
  INVX0 U3 ( .INP(stp_chk_en), .ZN(n1) );
endmodule


module data_sampling_test_1 ( dat_samp_en, edge_cnt, RX_IN, CLK, RST, prescale, 
        sampled_bit, test_si, test_so, test_se );
  input [5:0] edge_cnt;
  input [5:0] prescale;
  input dat_samp_en, RX_IN, CLK, RST, test_si, test_se;
  output sampled_bit, test_so;
  wire   n4, n5, n6, n7, n11, n12, n13, n14, n15, n16, n17, n20, n21, n22, n25,
         n26, n27, n29, n31, n32, n35, n36, n38, n39, n40, n41, n42, n1, n2,
         n3, n8, n9, n10, n18, n19, n23, n24, n28, n30, n33, n34, n37, n43,
         n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57,
         n58, n59, n62, n63, n65, n66, n67, n68;
  wire   [2:0] test_bits;

  AO21X1 U3 ( .IN1(n23), .IN2(n52), .IN3(n48), .Q(n38) );
  OAI22X1 U4 ( .IN1(n47), .IN2(n36), .IN3(n4), .IN4(n5), .QN(n39) );
  AOI22X1 U5 ( .IN1(n6), .IN2(test_bits[2]), .IN3(test_bits[0]), .IN4(
        test_bits[1]), .QN(n4) );
  NAND4X0 U12 ( .IN1(n56), .IN2(n45), .IN3(n11), .IN4(n12), .QN(n7) );
  NAND4X0 U24 ( .IN1(n26), .IN2(n53), .IN3(n25), .IN4(n54), .QN(n21) );
  AND3X1 U26 ( .IN1(n15), .IN2(n55), .IN3(n24), .Q(n27) );
  AND3X1 U27 ( .IN1(n29), .IN2(n58), .IN3(prescale[5]), .Q(n15) );
  NAND4X0 U37 ( .IN1(prescale[4]), .IN2(n35), .IN3(n58), .IN4(n57), .QN(n16)
         );
  NOR3X0 U40 ( .IN1(prescale[2]), .IN2(prescale[1]), .IN3(prescale[0]), .QN(
        n35) );
  AND3X1 U6 ( .IN1(n19), .IN2(dat_samp_en), .IN3(edge_cnt[1]), .Q(n12) );
  OR3X1 U7 ( .IN1(n16), .IN2(n28), .IN3(n55), .Q(n31) );
  OR3X1 U8 ( .IN1(n17), .IN2(n8), .IN3(n46), .Q(n32) );
  NAND3X1 U9 ( .IN1(edge_cnt[2]), .IN2(edge_cnt[3]), .IN3(n15), .QN(n14) );
  AO22X1 U10 ( .IN1(test_bits[1]), .IN2(n50), .IN3(n20), .IN4(n10), .Q(n41) );
  AO22X1 U11 ( .IN1(test_bits[0]), .IN2(n7), .IN3(n10), .IN4(n49), .Q(n40) );
  AO22X1 U13 ( .IN1(test_bits[2]), .IN2(n22), .IN3(n51), .IN4(n10), .Q(n42) );
  AND3X1 U14 ( .IN1(n45), .IN2(n54), .IN3(n25), .Q(n1) );
  DELLN1X2 U15 ( .INP(n33), .Z(n2) );
  INVX0 U16 ( .INP(edge_cnt[3]), .ZN(n3) );
  INVX0 U17 ( .INP(n3), .ZN(n8) );
  INVX0 U18 ( .INP(RX_IN), .ZN(n9) );
  INVX0 U19 ( .INP(n9), .ZN(n10) );
  INVX0 U20 ( .INP(edge_cnt[0]), .ZN(n18) );
  INVX0 U21 ( .INP(n18), .ZN(n19) );
  INVX0 U22 ( .INP(n18), .ZN(n23) );
  INVX0 U23 ( .INP(edge_cnt[2]), .ZN(n24) );
  INVX0 U25 ( .INP(n24), .ZN(n28) );
  DELLN1X2 U28 ( .INP(RST), .Z(n30) );
  DELLN1X2 U29 ( .INP(RST), .Z(n33) );
  DELLN1X2 U30 ( .INP(RST), .Z(n34) );
  DELLN1X2 U31 ( .INP(RST), .Z(n37) );
  AO221X1 U32 ( .IN1(n28), .IN2(n16), .IN3(n17), .IN4(n46), .IN5(n8), .Q(n13)
         );
  INVX0 U33 ( .INP(n43), .ZN(n44) );
  OR2X4 U34 ( .IN1(test_bits[0]), .IN2(n44), .Q(n6) );
  INVX0 U35 ( .INP(edge_cnt[5]), .ZN(n45) );
  INVX0 U36 ( .INP(edge_cnt[2]), .ZN(n46) );
  AND2X1 U38 ( .IN1(n26), .IN2(n1), .Q(n52) );
  NAND3X1 U39 ( .IN1(n31), .IN2(n56), .IN3(n32), .QN(n25) );
  INVX0 U41 ( .INP(edge_cnt[3]), .ZN(n55) );
  NOR2X0 U42 ( .IN1(n59), .IN2(prescale[4]), .QN(n29) );
  INVX0 U43 ( .INP(n35), .ZN(n59) );
  INVX0 U44 ( .INP(n20), .ZN(n50) );
  INVX0 U45 ( .INP(n7), .ZN(n49) );
  NAND2X1 U46 ( .IN1(n13), .IN2(n14), .QN(n11) );
  INVX0 U47 ( .INP(n5), .ZN(n47) );
  INVX0 U48 ( .INP(edge_cnt[5]), .ZN(n53) );
  INVX0 U49 ( .INP(edge_cnt[4]), .ZN(n56) );
  INVX0 U50 ( .INP(prescale[5]), .ZN(n57) );
  INVX0 U51 ( .INP(edge_cnt[1]), .ZN(n54) );
  INVX0 U52 ( .INP(n22), .ZN(n51) );
  NAND3X1 U53 ( .IN1(n29), .IN2(n57), .IN3(prescale[3]), .QN(n17) );
  INVX0 U54 ( .INP(prescale[3]), .ZN(n58) );
  NAND2X0 U55 ( .IN1(dat_samp_en), .IN2(n48), .QN(n5) );
  OA21X1 U56 ( .IN1(n27), .IN2(n56), .IN3(dat_samp_en), .Q(n26) );
  NAND2X0 U57 ( .IN1(n19), .IN2(n52), .QN(n22) );
  NOR2X0 U58 ( .IN1(n21), .IN2(n23), .QN(n20) );
  SDFFARX1 \test_bits_reg[2]  ( .D(n42), .SI(test_bits[1]), .SE(n67), .CLK(CLK), .RSTB(n33), .Q(test_bits[2]), .QN(test_so) );
  SDFFARX1 complete_sample_flag_reg ( .D(n38), .SI(test_si), .SE(n66), .CLK(
        CLK), .RSTB(n30), .Q(n48), .QN(n63) );
  SDFFARX1 sampled_bit_reg ( .D(n39), .SI(n63), .SE(n67), .CLK(CLK), .RSTB(n37), .Q(sampled_bit), .QN(n36) );
  SDFFARX1 \test_bits_reg[0]  ( .D(n40), .SI(n36), .SE(n68), .CLK(CLK), .RSTB(
        n34), .Q(test_bits[0]), .QN(n62) );
  SDFFARX1 \test_bits_reg[1]  ( .D(n41), .SI(n62), .SE(n66), .CLK(CLK), .RSTB(
        n2), .Q(test_bits[1]), .QN(n43) );
  INVX0 U59 ( .INP(test_se), .ZN(n65) );
  INVX0 U60 ( .INP(n65), .ZN(n66) );
  INVX0 U61 ( .INP(n65), .ZN(n67) );
  INVX0 U62 ( .INP(n65), .ZN(n68) );
endmodule


module deserializer_test_1 ( deser_en, sampled_bit, CLK, RST, P_DATA, bit_cnt, 
        PAR_EN, test_si2, test_si1, test_so1, test_se );
  output [7:0] P_DATA;
  input [3:0] bit_cnt;
  input deser_en, sampled_bit, CLK, RST, PAR_EN, test_si2, test_si1, test_se;
  output test_so1;
  wire   n93, n94, n95, n96, n97, n98, n99, n100, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n56, n57, n58, n59, n60, n61, n63, n64, n65, n66, n67, n68,
         n69, n70, n72, n73, n75, n77, n78, n80, n81, n83, n84, n86, n87, n89,
         n90, n92;

  AO22X1 U18 ( .IN1(n11), .IN2(n47), .IN3(n77), .IN4(n13), .Q(n25) );
  NAND4X0 U19 ( .IN1(n6), .IN2(n14), .IN3(n51), .IN4(n52), .QN(n13) );
  AO22X1 U20 ( .IN1(n46), .IN2(sampled_bit), .IN3(n86), .IN4(n15), .Q(n26) );
  AO22X1 U21 ( .IN1(n45), .IN2(n11), .IN3(n70), .IN4(n17), .Q(n27) );
  AO22X1 U23 ( .IN1(n44), .IN2(n12), .IN3(n80), .IN4(n18), .Q(n28) );
  AO22X1 U25 ( .IN1(n43), .IN2(sampled_bit), .IN3(n89), .IN4(n20), .Q(n29) );
  AO22X1 U27 ( .IN1(n42), .IN2(n11), .IN3(n83), .IN4(n21), .Q(n30) );
  AO22X1 U29 ( .IN1(n41), .IN2(n12), .IN3(n73), .IN4(n22), .Q(n31) );
  AO22X1 U32 ( .IN1(n49), .IN2(n12), .IN3(n92), .IN4(n23), .Q(n32) );
  NAND4X0 U33 ( .IN1(bit_cnt[3]), .IN2(deser_en), .IN3(n24), .IN4(n39), .QN(
        n23) );
  DELLN1X2 U2 ( .INP(n1), .Z(n35) );
  NAND3X1 U3 ( .IN1(n6), .IN2(n51), .IN3(n19), .QN(n20) );
  NAND3X1 U4 ( .IN1(n9), .IN2(bit_cnt[0]), .IN3(n38), .QN(n22) );
  AND2X1 U5 ( .IN1(n5), .IN2(n14), .Q(n19) );
  DELLN2X2 U6 ( .INP(RST), .Z(n33) );
  DELLN2X2 U7 ( .INP(RST), .Z(n34) );
  DELLN1X2 U8 ( .INP(n3), .Z(n1) );
  DELLN1X2 U9 ( .INP(n4), .Z(n2) );
  DELLN2X2 U10 ( .INP(RST), .Z(n3) );
  DELLN2X2 U11 ( .INP(RST), .Z(n4) );
  DELLN2X2 U12 ( .INP(RST), .Z(n36) );
  NBUFFX4 U13 ( .INP(bit_cnt[2]), .Z(n5) );
  INVX0 U14 ( .INP(n39), .ZN(n6) );
  INVX0 U15 ( .INP(bit_cnt[1]), .ZN(n7) );
  INVX0 U16 ( .INP(n7), .ZN(n8) );
  INVX0 U17 ( .INP(n7), .ZN(n9) );
  INVX0 U22 ( .INP(sampled_bit), .ZN(n10) );
  INVX0 U24 ( .INP(n10), .ZN(n11) );
  INVX0 U26 ( .INP(n10), .ZN(n12) );
  INVX0 U28 ( .INP(n19), .ZN(n37) );
  INVX0 U30 ( .INP(n37), .ZN(n38) );
  DELLN2X2 U31 ( .INP(bit_cnt[0]), .Z(n50) );
  INVX0 U34 ( .INP(n50), .ZN(n39) );
  INVX0 U35 ( .INP(n50), .ZN(n40) );
  NAND3X1 U36 ( .IN1(n40), .IN2(n51), .IN3(n19), .QN(n18) );
  NAND3X4 U37 ( .IN1(n8), .IN2(n39), .IN3(n38), .QN(n21) );
  AND3X1 U38 ( .IN1(n14), .IN2(n52), .IN3(n9), .Q(n16) );
  NOR2X0 U39 ( .IN1(n48), .IN2(bit_cnt[3]), .QN(n14) );
  INVX0 U40 ( .INP(n15), .ZN(n46) );
  NAND2X0 U41 ( .IN1(n16), .IN2(n40), .QN(n15) );
  INVX0 U42 ( .INP(n17), .ZN(n45) );
  NAND2X0 U43 ( .IN1(n16), .IN2(n6), .QN(n17) );
  INVX0 U44 ( .INP(n13), .ZN(n47) );
  INVX0 U45 ( .INP(n23), .ZN(n49) );
  NOR2X0 U46 ( .IN1(n5), .IN2(n8), .QN(n24) );
  INVX0 U47 ( .INP(n8), .ZN(n51) );
  INVX0 U48 ( .INP(n5), .ZN(n52) );
  INVX0 U49 ( .INP(n18), .ZN(n44) );
  INVX0 U50 ( .INP(n22), .ZN(n41) );
  INVX0 U51 ( .INP(n21), .ZN(n42) );
  INVX0 U52 ( .INP(deser_en), .ZN(n48) );
  INVX0 U53 ( .INP(n20), .ZN(n43) );
  SDFFARX1 \P_DATA_reg[7]  ( .D(n32), .SI(test_si2), .SE(n68), .CLK(CLK), 
        .RSTB(n33), .Q(n93) );
  SDFFARX1 \P_DATA_reg[6]  ( .D(n31), .SI(n61), .SE(n67), .CLK(CLK), .RSTB(n1), 
        .Q(n94), .QN(test_so1) );
  SDFFARX1 \P_DATA_reg[5]  ( .D(n30), .SI(n60), .SE(n66), .CLK(CLK), .RSTB(n2), 
        .Q(n95), .QN(n61) );
  SDFFARX1 \P_DATA_reg[4]  ( .D(n29), .SI(n59), .SE(n65), .CLK(CLK), .RSTB(n3), 
        .Q(n96), .QN(n60) );
  SDFFARX1 \P_DATA_reg[3]  ( .D(n28), .SI(n58), .SE(n68), .CLK(CLK), .RSTB(n35), .Q(n97), .QN(n59) );
  SDFFARX1 \P_DATA_reg[2]  ( .D(n27), .SI(n57), .SE(n67), .CLK(CLK), .RSTB(n36), .Q(n98), .QN(n58) );
  SDFFARX1 \P_DATA_reg[1]  ( .D(n26), .SI(n56), .SE(n66), .CLK(CLK), .RSTB(n4), 
        .Q(n99), .QN(n57) );
  SDFFARX1 \P_DATA_reg[0]  ( .D(n25), .SI(test_si1), .SE(n65), .CLK(CLK), 
        .RSTB(n34), .Q(n100), .QN(n56) );
  NBUFFX2 U54 ( .INP(n64), .Z(n63) );
  INVX0 U55 ( .INP(test_se), .ZN(n64) );
  INVX0 U56 ( .INP(n63), .ZN(n65) );
  INVX0 U57 ( .INP(n63), .ZN(n66) );
  INVX0 U58 ( .INP(n63), .ZN(n67) );
  INVX0 U59 ( .INP(n64), .ZN(n68) );
  INVX0 U60 ( .INP(n98), .ZN(n69) );
  INVX0 U61 ( .INP(n69), .ZN(n70) );
  INVX0 U62 ( .INP(n69), .ZN(P_DATA[2]) );
  INVX0 U63 ( .INP(n94), .ZN(n72) );
  INVX0 U64 ( .INP(n72), .ZN(n73) );
  INVX0 U65 ( .INP(n72), .ZN(P_DATA[6]) );
  INVX0 U66 ( .INP(n100), .ZN(n75) );
  INVX0 U67 ( .INP(n75), .ZN(P_DATA[0]) );
  INVX0 U68 ( .INP(n75), .ZN(n77) );
  INVX0 U69 ( .INP(n97), .ZN(n78) );
  INVX0 U70 ( .INP(n78), .ZN(P_DATA[3]) );
  INVX0 U71 ( .INP(n78), .ZN(n80) );
  INVX0 U72 ( .INP(n95), .ZN(n81) );
  INVX0 U73 ( .INP(n81), .ZN(P_DATA[5]) );
  INVX0 U74 ( .INP(n81), .ZN(n83) );
  INVX0 U75 ( .INP(n99), .ZN(n84) );
  INVX0 U76 ( .INP(n84), .ZN(P_DATA[1]) );
  INVX0 U77 ( .INP(n84), .ZN(n86) );
  INVX0 U78 ( .INP(n96), .ZN(n87) );
  INVX0 U79 ( .INP(n87), .ZN(P_DATA[4]) );
  INVX0 U80 ( .INP(n87), .ZN(n89) );
  INVX0 U81 ( .INP(n93), .ZN(n90) );
  INVX0 U82 ( .INP(n90), .ZN(P_DATA[7]) );
  INVX0 U83 ( .INP(n90), .ZN(n92) );
endmodule


module edge_bit_counter_test_1 ( enable, CLK, RST, bit_cnt, edge_cnt, prescale, 
        PAR_EN, from_parity, test_si2, test_si1, test_so2, test_so1, test_se
 );
  output [3:0] bit_cnt;
  output [5:0] edge_cnt;
  input [5:0] prescale;
  input enable, CLK, RST, PAR_EN, from_parity, test_si2, test_si1, test_se;
  output test_so2, test_so1;
  wire   n128, n103, n104, n105, n106, n107, N9, N10, N11, N12, N13, N14, N15,
         N16, N17, N18, N19, N20, N21, n6, n7, n10, n12, n13, n14, n16, n17,
         n18, n21, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, \add_23/carry[5] , \add_23/carry[4] ,
         \add_23/carry[3] , \add_23/carry[2] , n1, n2, n3, n4, n5, n8, n9, n11,
         n15, n19, n20, n22, n40, n41, n42, n43, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n57, n58, n59, n60, n62, n63, n64, n65, n66,
         n67, n68, n69, n70, n71, n72, n74, n75, n77, n78, n79, n80, n81, n82,
         n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96,
         n97, n98, n99, n100, n101, n102, n111, n112, n113, n114, n115, n116,
         n117, n118, n119, n120, n121, n122, n124, n125, n126, n127;
  assign test_so2 = n103;
  assign test_so1 = n35;

  AO22X1 U3 ( .IN1(n63), .IN2(n45), .IN3(N12), .IN4(n60), .Q(n28) );
  AO22X1 U4 ( .IN1(n63), .IN2(edge_cnt[3]), .IN3(N11), .IN4(n59), .Q(n29) );
  AO22X1 U5 ( .IN1(n102), .IN2(n127), .IN3(N10), .IN4(n60), .Q(n30) );
  AO22X1 U6 ( .IN1(n64), .IN2(n106), .IN3(N9), .IN4(n60), .Q(n31) );
  AO22X1 U9 ( .IN1(n64), .IN2(n65), .IN3(N13), .IN4(n59), .Q(n32) );
  AO22X1 U10 ( .IN1(n64), .IN2(n46), .IN3(n95), .IN4(n59), .Q(n33) );
  XNOR2X1 U13 ( .IN1(n49), .IN2(n7), .Q(n36) );
  AO22X1 U15 ( .IN1(n10), .IN2(n52), .IN3(n13), .IN4(n12), .Q(n37) );
  NAND4X0 U21 ( .IN1(n121), .IN2(n13), .IN3(n18), .IN4(n101), .QN(n17) );
  OAI21X1 U25 ( .IN1(n21), .IN2(n55), .IN3(n99), .QN(n16) );
  NAND3X0 U28 ( .IN1(n23), .IN2(n99), .IN3(n48), .QN(n14) );
  OR3X1 U31 ( .IN1(PAR_EN), .IN2(n67), .IN3(n52), .Q(n25) );
  NAND3X0 U32 ( .IN1(PAR_EN), .IN2(n53), .IN3(n68), .QN(n24) );
  HADDX1 \add_23/U1_1_4  ( .A0(n71), .B0(\add_23/carry[4] ), .C1(
        \add_23/carry[5] ), .SO(N12) );
  HADDX1 U7 ( .A0(n50), .B0(n46), .C1(\add_23/carry[2] ), .SO(N9) );
  HADDX1 U8 ( .A0(n126), .B0(\add_23/carry[2] ), .C1(\add_23/carry[3] ), .SO(
        N10) );
  HADDX1 U11 ( .A0(n104), .B0(\add_23/carry[3] ), .C1(\add_23/carry[4] ), .SO(
        N11) );
  DELLN1X2 U12 ( .INP(n5), .Z(n22) );
  AND2X1 U14 ( .IN1(N21), .IN2(enable), .Q(n2) );
  NBUFFX4 U16 ( .INP(prescale[0]), .Z(n3) );
  INVX0 U17 ( .INP(n19), .ZN(n4) );
  INVX0 U18 ( .INP(n4), .ZN(n5) );
  INVX0 U19 ( .INP(n11), .ZN(n8) );
  INVX0 U20 ( .INP(n11), .ZN(n9) );
  DELLN2X2 U22 ( .INP(RST), .Z(n40) );
  INVX0 U23 ( .INP(n42), .ZN(n11) );
  INVX0 U24 ( .INP(n11), .ZN(n15) );
  DELLN2X2 U26 ( .INP(RST), .Z(n42) );
  DELLN2X2 U27 ( .INP(RST), .Z(n19) );
  DELLN2X2 U29 ( .INP(RST), .Z(n20) );
  DELLN2X2 U30 ( .INP(RST), .Z(n41) );
  INVX0 U33 ( .INP(n43), .ZN(edge_cnt[5]) );
  INVX0 U34 ( .INP(n70), .ZN(n45) );
  INVX0 U35 ( .INP(n75), .ZN(n46) );
  INVX0 U36 ( .INP(n26), .ZN(n47) );
  INVX0 U37 ( .INP(n47), .ZN(n48) );
  INVX0 U38 ( .INP(n47), .ZN(n49) );
  INVX0 U39 ( .INP(n72), .ZN(n50) );
  INVX0 U40 ( .INP(n100), .ZN(n51) );
  INVX0 U41 ( .INP(n51), .ZN(n52) );
  INVX0 U42 ( .INP(n51), .ZN(n53) );
  INVX0 U43 ( .INP(n2), .ZN(n54) );
  INVX0 U44 ( .INP(n2), .ZN(n55) );
  INVX0 U45 ( .INP(n1), .ZN(edge_cnt[3]) );
  INVX0 U46 ( .INP(n1), .ZN(n57) );
  INVX0 U47 ( .INP(n6), .ZN(n58) );
  INVX0 U48 ( .INP(n58), .ZN(n59) );
  INVX0 U49 ( .INP(n58), .ZN(n60) );
  AO22X2 U50 ( .IN1(n55), .IN2(n96), .IN3(n13), .IN4(n69), .Q(n38) );
  INVX0 U51 ( .INP(n74), .ZN(edge_cnt[2]) );
  INVX0 U52 ( .INP(n102), .ZN(n62) );
  INVX0 U53 ( .INP(n62), .ZN(n63) );
  INVX0 U54 ( .INP(n62), .ZN(n64) );
  INVX0 U55 ( .INP(n43), .ZN(n65) );
  INVX0 U56 ( .INP(n35), .ZN(n66) );
  INVX0 U57 ( .INP(n66), .ZN(n67) );
  INVX0 U58 ( .INP(n66), .ZN(n68) );
  INVX0 U59 ( .INP(n66), .ZN(n69) );
  INVX0 U60 ( .INP(enable), .ZN(n102) );
  INVX0 U61 ( .INP(N15), .ZN(n94) );
  INVX0 U62 ( .INP(n14), .ZN(n97) );
  INVX0 U63 ( .INP(n18), .ZN(n98) );
  AO21X1 U64 ( .IN1(prescale[1]), .IN2(n3), .IN3(n77), .Q(N15) );
  NAND2X1 U65 ( .IN1(n24), .IN2(n25), .QN(n23) );
  INVX0 U66 ( .INP(n70), .ZN(n71) );
  OA21X1 U67 ( .IN1(n49), .IN2(n98), .IN3(n14), .Q(n21) );
  INVX0 U68 ( .INP(n69), .ZN(n96) );
  NOR2X0 U69 ( .IN1(n68), .IN2(n53), .QN(n12) );
  AO21X1 U70 ( .IN1(n69), .IN2(n14), .IN3(n55), .Q(n10) );
  NOR2X0 U71 ( .IN1(n67), .IN2(n27), .QN(n18) );
  INVX0 U72 ( .INP(n27), .ZN(n100) );
  INVX0 U73 ( .INP(n120), .ZN(n99) );
  INVX0 U74 ( .INP(n48), .ZN(n101) );
  NAND2X0 U75 ( .IN1(n16), .IN2(n17), .QN(n39) );
  INVX0 U76 ( .INP(n3), .ZN(N14) );
  NOR2X0 U77 ( .IN1(n63), .IN2(N21), .QN(n6) );
  NOR4X0 U78 ( .IN1(n93), .IN2(n92), .IN3(n91), .IN4(n90), .QN(N21) );
  INVX0 U79 ( .INP(n77), .ZN(n81) );
  INVX0 U80 ( .INP(n78), .ZN(n82) );
  NOR2X0 U81 ( .IN1(n98), .IN2(n54), .QN(n7) );
  INVX0 U82 ( .INP(n72), .ZN(edge_cnt[1]) );
  INVX0 U83 ( .INP(n79), .ZN(n83) );
  INVX0 U84 ( .INP(n80), .ZN(n84) );
  NOR2X0 U85 ( .IN1(n54), .IN2(n97), .QN(n13) );
  INVX0 U86 ( .INP(n75), .ZN(edge_cnt[0]) );
  INVX0 U87 ( .INP(n107), .ZN(n95) );
  XOR2X1 U88 ( .IN1(\add_23/carry[5] ), .IN2(n103), .Q(N13) );
  NOR2X0 U89 ( .IN1(prescale[1]), .IN2(prescale[0]), .QN(n77) );
  NOR2X0 U90 ( .IN1(n81), .IN2(prescale[2]), .QN(n78) );
  AO21X1 U91 ( .IN1(prescale[2]), .IN2(n81), .IN3(n78), .Q(N16) );
  NOR2X0 U92 ( .IN1(n82), .IN2(prescale[3]), .QN(n79) );
  AO21X1 U93 ( .IN1(prescale[3]), .IN2(n82), .IN3(n79), .Q(N17) );
  NOR2X0 U94 ( .IN1(n83), .IN2(prescale[4]), .QN(n80) );
  AO21X1 U95 ( .IN1(prescale[4]), .IN2(n83), .IN3(n80), .Q(N18) );
  NOR2X0 U96 ( .IN1(n84), .IN2(prescale[5]), .QN(N20) );
  AO21X1 U97 ( .IN1(prescale[5]), .IN2(n84), .IN3(N20), .Q(N19) );
  NOR2X0 U98 ( .IN1(n95), .IN2(N14), .QN(n85) );
  OA22X1 U99 ( .IN1(n85), .IN2(n94), .IN3(n106), .IN4(n85), .Q(n89) );
  XOR2X1 U100 ( .IN1(N19), .IN2(n65), .Q(n88) );
  AND2X1 U101 ( .IN1(N14), .IN2(n95), .Q(n86) );
  OA22X1 U102 ( .IN1(N15), .IN2(n86), .IN3(n86), .IN4(n72), .Q(n87) );
  OR4X1 U103 ( .IN1(n89), .IN2(n88), .IN3(N20), .IN4(n87), .Q(n93) );
  XOR2X1 U104 ( .IN1(N18), .IN2(n45), .Q(n92) );
  XOR2X1 U105 ( .IN1(N16), .IN2(edge_cnt[2]), .Q(n91) );
  XOR2X1 U106 ( .IN1(N17), .IN2(n57), .Q(n90) );
  SDFFARX1 \edge_cnt_reg[3]  ( .D(n29), .SI(n126), .SE(n112), .CLK(CLK), 
        .RSTB(n41), .Q(n104), .QN(n1) );
  SDFFARX1 \edge_cnt_reg[4]  ( .D(n28), .SI(n104), .SE(n118), .CLK(CLK), 
        .RSTB(n42), .Q(edge_cnt[4]), .QN(n70) );
  SDFFARX1 \bit_cnt_reg[3]  ( .D(n39), .SI(n26), .SE(test_se), .CLK(CLK), 
        .RSTB(n19), .Q(bit_cnt[3]), .QN(n34) );
  SDFFARX1 \edge_cnt_reg[5]  ( .D(n32), .SI(n70), .SE(n111), .CLK(CLK), .RSTB(
        n22), .Q(n103), .QN(n43) );
  SDFFARX1 \edge_cnt_reg[2]  ( .D(n30), .SI(n106), .SE(n114), .CLK(CLK), 
        .RSTB(n8), .Q(n105), .QN(n74) );
  SDFFARX1 \edge_cnt_reg[1]  ( .D(n31), .SI(n107), .SE(n112), .CLK(CLK), 
        .RSTB(n20), .Q(n106), .QN(n72) );
  SDFFARX1 \edge_cnt_reg[0]  ( .D(n33), .SI(n120), .SE(n118), .CLK(CLK), 
        .RSTB(n40), .Q(n107), .QN(n75) );
  SDFFARX1 \bit_cnt_reg[0]  ( .D(n38), .SI(test_si1), .SE(n113), .CLK(CLK), 
        .RSTB(n5), .Q(bit_cnt[0]), .QN(n35) );
  SDFFARX1 \bit_cnt_reg[1]  ( .D(n37), .SI(test_si2), .SE(n111), .CLK(CLK), 
        .RSTB(n15), .Q(n128), .QN(n27) );
  SDFFARX1 \bit_cnt_reg[2]  ( .D(n36), .SI(n124), .SE(n113), .CLK(CLK), .RSTB(
        n9), .Q(bit_cnt[2]), .QN(n26) );
  DELLN2X2 U107 ( .INP(n115), .Z(n116) );
  INVX0 U108 ( .INP(n116), .ZN(n111) );
  INVX0 U109 ( .INP(n116), .ZN(n112) );
  DELLN2X2 U110 ( .INP(n115), .Z(n117) );
  INVX0 U111 ( .INP(n117), .ZN(n113) );
  INVX0 U112 ( .INP(n117), .ZN(n114) );
  INVX0 U113 ( .INP(test_se), .ZN(n115) );
  INVX0 U114 ( .INP(n115), .ZN(n118) );
  INVX0 U115 ( .INP(n34), .ZN(n119) );
  INVX0 U116 ( .INP(n119), .ZN(n120) );
  INVX0 U117 ( .INP(n119), .ZN(n121) );
  INVX0 U118 ( .INP(n128), .ZN(n122) );
  INVX0 U119 ( .INP(n122), .ZN(bit_cnt[1]) );
  INVX0 U120 ( .INP(n122), .ZN(n124) );
  INVX0 U121 ( .INP(n105), .ZN(n125) );
  INVX0 U122 ( .INP(n125), .ZN(n126) );
  INVX0 U123 ( .INP(n125), .ZN(n127) );
endmodule


module parity_check_test_1 ( par_chk_en, sampled_bit, PAR_TYP, CLK, RST, 
        P_DATA, par_err, test_si, test_so, test_se );
  input [7:0] P_DATA;
  input par_chk_en, sampled_bit, PAR_TYP, CLK, RST, test_si, test_se;
  output par_err, test_so;
  wire   N13, n1, n2, n3, n4, n5, n6;

  AND2X1 U3 ( .IN1(par_chk_en), .IN2(n1), .Q(N13) );
  XOR3X1 U4 ( .IN1(P_DATA[2]), .IN2(PAR_TYP), .IN3(n2), .Q(n1) );
  XOR3X1 U5 ( .IN1(n3), .IN2(n4), .IN3(n5), .Q(n2) );
  XOR3X1 U6 ( .IN1(P_DATA[6]), .IN2(P_DATA[5]), .IN3(n6), .Q(n5) );
  XOR2X1 U8 ( .IN1(P_DATA[1]), .IN2(P_DATA[0]), .Q(n4) );
  XOR2X1 U9 ( .IN1(P_DATA[4]), .IN2(P_DATA[3]), .Q(n3) );
  XOR2X2 U7 ( .IN1(sampled_bit), .IN2(P_DATA[7]), .Q(n6) );
  SDFFARX1 par_err_reg ( .D(N13), .SI(test_si), .SE(test_se), .CLK(CLK), 
        .RSTB(RST), .Q(par_err), .QN(test_so) );
endmodule


module RX_FSM_test_1 ( RX_IN, PAR_EN, edge_cnt, bit_cnt, par_err, strt_glitch, 
        stp_err, CLK, RST, prescale, dat_samp_en, enable, par_chk_en, 
        strt_chk_en, stp_chk_en, deser_en, data_valid, from_parity, test_si, 
        test_so, test_se );
  input [5:0] edge_cnt;
  input [3:0] bit_cnt;
  input [5:0] prescale;
  input RX_IN, PAR_EN, par_err, strt_glitch, stp_err, CLK, RST, test_si,
         test_se;
  output dat_samp_en, enable, par_chk_en, strt_chk_en, stp_chk_en, deser_en,
         data_valid, from_parity, test_so;
  wire   delay_parity, N42, N43, N44, N45, N46, N47, N48, N49, n12, n16, n17,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n47, n48, n49, n1, n2, n3, n4,
         n5, n6, n7, n8, n9, n10, n11, n13, n14, n15, n18, n19, n20, n21, n22,
         n45, n46, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61,
         n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75,
         n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n92, n93, n94, n95, n99, n100, n101, n102, n103, n104;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  NOR4X1 U13 ( .IN1(edge_cnt[5]), .IN2(n4), .IN3(n18), .IN4(n6), .QN(n40) );
  AO222X1 U27 ( .IN1(n92), .IN2(n87), .IN3(n29), .IN4(n30), .IN5(n59), .IN6(
        from_parity), .Q(next_state[2]) );
  AO21X1 U28 ( .IN1(n59), .IN2(n24), .IN3(n32), .Q(next_state[1]) );
  OAI21X1 U29 ( .IN1(n64), .IN2(n30), .IN3(n88), .QN(next_state[0]) );
  NOR3X0 U31 ( .IN1(bit_cnt[0]), .IN2(bit_cnt[2]), .IN3(bit_cnt[1]), .QN(n34)
         );
  AO221X1 U32 ( .IN1(RX_IN), .IN2(n37), .IN3(n57), .IN4(n94), .IN5(n17), .Q(
        n36) );
  NAND4X0 U33 ( .IN1(n38), .IN2(n31), .IN3(n27), .IN4(n25), .QN(enable) );
  NAND4X0 U35 ( .IN1(n50), .IN2(n19), .IN3(n43), .IN4(n65), .QN(n42) );
  AND2X1 U40 ( .IN1(n17), .IN2(n35), .Q(data_valid) );
  NOR3X0 U41 ( .IN1(strt_glitch), .IN2(stp_err), .IN3(par_err), .QN(n35) );
  OR2X1 U42 ( .IN1(n33), .IN2(n32), .Q(dat_samp_en) );
  AOI21X1 U48 ( .IN1(n37), .IN2(n94), .IN3(n57), .QN(n38) );
  NOR3X0 U50 ( .IN1(n58), .IN2(n104), .IN3(current_state[0]), .QN(n37) );
  AND4X1 U3 ( .IN1(n9), .IN2(n39), .IN3(edge_cnt[2]), .IN4(n40), .Q(n28) );
  AND2X4 U5 ( .IN1(n64), .IN2(n27), .Q(n2) );
  INVX0 U6 ( .INP(prescale[1]), .ZN(n3) );
  INVX0 U7 ( .INP(n3), .ZN(n4) );
  INVX0 U8 ( .INP(prescale[2]), .ZN(n5) );
  INVX0 U9 ( .INP(n5), .ZN(n6) );
  DELLN1X2 U10 ( .INP(n52), .Z(n7) );
  INVX0 U11 ( .INP(edge_cnt[1]), .ZN(n8) );
  INVX0 U12 ( .INP(n8), .ZN(n9) );
  INVX0 U14 ( .INP(prescale[4]), .ZN(n10) );
  INVX0 U15 ( .INP(n10), .ZN(n11) );
  INVX0 U16 ( .INP(n10), .ZN(n13) );
  INVX0 U17 ( .INP(prescale[0]), .ZN(n14) );
  INVX0 U18 ( .INP(n14), .ZN(n15) );
  INVX0 U19 ( .INP(n14), .ZN(n18) );
  DELLN2X2 U20 ( .INP(edge_cnt[4]), .Z(n19) );
  INVX0 U21 ( .INP(prescale[3]), .ZN(n20) );
  INVX0 U22 ( .INP(n20), .ZN(n21) );
  INVX0 U23 ( .INP(n20), .ZN(n22) );
  INVX0 U24 ( .INP(prescale[5]), .ZN(n45) );
  INVX0 U25 ( .INP(n45), .ZN(n46) );
  INVX0 U26 ( .INP(n45), .ZN(n50) );
  DELLN1X2 U30 ( .INP(RST), .Z(n51) );
  DELLN1X2 U34 ( .INP(RST), .Z(n52) );
  DELLN1X2 U36 ( .INP(RST), .Z(n53) );
  DELLN1X2 U37 ( .INP(RST), .Z(n54) );
  AND3X4 U38 ( .IN1(bit_cnt[3]), .IN2(n59), .IN3(n34), .Q(n30) );
  INVX0 U39 ( .INP(n25), .ZN(n55) );
  INVX0 U43 ( .INP(n55), .ZN(n56) );
  INVX0 U44 ( .INP(n93), .ZN(n57) );
  INVX0 U45 ( .INP(n62), .ZN(n58) );
  OR4X1 U46 ( .IN1(n80), .IN2(n81), .IN3(N48), .IN4(n79), .Q(n85) );
  NOR4X0 U49 ( .IN1(n85), .IN2(n84), .IN3(n83), .IN4(n82), .QN(n59) );
  NBUFFX2 U51 ( .INP(n69), .Z(n66) );
  NAND2X1 U52 ( .IN1(n2), .IN2(n47), .QN(n32) );
  INVX0 U53 ( .INP(N43), .ZN(n86) );
  NOR2X0 U54 ( .IN1(n93), .IN2(n23), .QN(strt_chk_en) );
  INVX0 U55 ( .INP(n24), .ZN(n93) );
  INVX0 U56 ( .INP(n56), .ZN(n92) );
  NOR4X0 U57 ( .IN1(n85), .IN2(n84), .IN3(n83), .IN4(n82), .QN(N49) );
  INVX0 U58 ( .INP(RX_IN), .ZN(n94) );
  AO21X1 U59 ( .IN1(n13), .IN2(n75), .IN3(n72), .Q(N46) );
  INVX0 U60 ( .INP(n11), .ZN(n95) );
  NOR2X0 U61 ( .IN1(n60), .IN2(n61), .QN(n44) );
  NOR3X0 U62 ( .IN1(n90), .IN2(prescale[3]), .IN3(n95), .QN(n60) );
  AND3X1 U63 ( .IN1(n90), .IN2(n95), .IN3(n22), .Q(n61) );
  NOR2X0 U64 ( .IN1(delay_parity), .IN2(n64), .QN(n29) );
  NAND2X1 U65 ( .IN1(n35), .IN2(n36), .QN(n49) );
  NOR2X0 U66 ( .IN1(n23), .IN2(n63), .QN(par_chk_en) );
  INVX0 U67 ( .INP(n18), .ZN(N42) );
  AO21X1 U68 ( .IN1(n6), .IN2(n73), .IN3(n70), .Q(N44) );
  NOR2X0 U69 ( .IN1(n73), .IN2(prescale[2]), .QN(n70) );
  INVX0 U70 ( .INP(n33), .ZN(n88) );
  NAND2X0 U71 ( .IN1(n38), .IN2(n48), .QN(n33) );
  INVX0 U72 ( .INP(n70), .ZN(n74) );
  AND3X1 U73 ( .IN1(n62), .IN2(n12), .IN3(current_state[0]), .Q(n24) );
  INVX0 U74 ( .INP(from_parity), .ZN(n63) );
  INVX0 U75 ( .INP(n27), .ZN(from_parity) );
  OR3X2 U76 ( .IN1(edge_cnt[4]), .IN2(n50), .IN3(n44), .Q(n41) );
  DELLN2X2 U77 ( .INP(n31), .Z(n64) );
  NAND3X1 U78 ( .IN1(current_state[0]), .IN2(n12), .IN3(n58), .QN(n31) );
  INVX0 U79 ( .INP(n67), .ZN(n65) );
  INVX0 U80 ( .INP(n69), .ZN(n73) );
  NOR2X0 U81 ( .IN1(n11), .IN2(n21), .QN(n43) );
  INVX0 U82 ( .INP(n71), .ZN(n75) );
  INVX0 U83 ( .INP(n72), .ZN(n76) );
  INVX0 U84 ( .INP(edge_cnt[3]), .ZN(n67) );
  INVX0 U85 ( .INP(n67), .ZN(n68) );
  NAND2X0 U86 ( .IN1(n41), .IN2(n42), .QN(n39) );
  NAND2X0 U87 ( .IN1(n28), .IN2(n89), .QN(n23) );
  NOR2X0 U88 ( .IN1(n56), .IN2(n26), .QN(stp_chk_en) );
  INVX0 U89 ( .INP(edge_cnt[0]), .ZN(n89) );
  NAND2X0 U90 ( .IN1(n92), .IN2(n87), .QN(n47) );
  INVX0 U91 ( .INP(n68), .ZN(n90) );
  NOR2X0 U92 ( .IN1(n26), .IN2(n31), .QN(deser_en) );
  INVX0 U93 ( .INP(N49), .ZN(n87) );
  NAND3X1 U94 ( .IN1(n92), .IN2(n94), .IN3(N49), .QN(n48) );
  NAND2X0 U95 ( .IN1(edge_cnt[0]), .IN2(n28), .QN(n26) );
  NOR2X0 U96 ( .IN1(prescale[1]), .IN2(n15), .QN(n69) );
  AO21X1 U97 ( .IN1(n4), .IN2(n15), .IN3(n66), .Q(N43) );
  NOR2X0 U98 ( .IN1(n74), .IN2(n21), .QN(n71) );
  AO21X1 U99 ( .IN1(n22), .IN2(n74), .IN3(n71), .Q(N45) );
  NOR2X0 U100 ( .IN1(n75), .IN2(n13), .QN(n72) );
  NOR2X0 U101 ( .IN1(n76), .IN2(n46), .QN(N48) );
  AO21X1 U102 ( .IN1(n46), .IN2(n76), .IN3(N48), .Q(N47) );
  NOR2X0 U103 ( .IN1(n89), .IN2(N42), .QN(n77) );
  OA22X1 U104 ( .IN1(n77), .IN2(n86), .IN3(n9), .IN4(n77), .Q(n81) );
  XOR2X1 U105 ( .IN1(N47), .IN2(edge_cnt[5]), .Q(n80) );
  AND2X1 U106 ( .IN1(N42), .IN2(n89), .Q(n78) );
  OA22X1 U107 ( .IN1(N43), .IN2(n78), .IN3(n78), .IN4(n8), .Q(n79) );
  XOR2X1 U108 ( .IN1(N46), .IN2(n19), .Q(n84) );
  XOR2X1 U109 ( .IN1(N44), .IN2(edge_cnt[2]), .Q(n83) );
  XOR2X1 U110 ( .IN1(N45), .IN2(n65), .Q(n82) );
  SDFFARX1 delay_parity_reg ( .D(PAR_EN), .SI(n104), .SE(n101), .CLK(CLK), 
        .RSTB(n52), .Q(delay_parity), .QN(n99) );
  SDFFARX1 \current_state_reg[2]  ( .D(next_state[2]), .SI(n1), .SE(n103), 
        .CLK(CLK), .RSTB(n53), .Q(current_state[2]), .QN(n12) );
  SDFFARX1 \current_state_reg[1]  ( .D(next_state[1]), .SI(n16), .SE(n102), 
        .CLK(CLK), .RSTB(n51), .Q(n1), .QN(n62) );
  SDFFARX1 \current_state_reg[0]  ( .D(next_state[0]), .SI(test_si), .SE(n101), 
        .CLK(CLK), .RSTB(n54), .Q(current_state[0]), .QN(n16) );
  SDFFARX1 error_detected_reg ( .D(n49), .SI(n99), .SE(n102), .CLK(CLK), 
        .RSTB(n7), .Q(test_so), .QN(n17) );
  INVX0 U4 ( .INP(test_se), .ZN(n100) );
  INVX0 U47 ( .INP(n100), .ZN(n101) );
  INVX0 U111 ( .INP(n100), .ZN(n102) );
  INVX0 U112 ( .INP(n100), .ZN(n103) );
  NAND3X1 U113 ( .IN1(n1), .IN2(n16), .IN3(current_state[2]), .QN(n25) );
  NAND3X1 U114 ( .IN1(n16), .IN2(n12), .IN3(n1), .QN(n27) );
  NBUFFX2 U115 ( .INP(current_state[2]), .Z(n104) );
endmodule


module UART_RX_top_test_1 ( RX_IN, PAR_EN, PAR_TYP, prescale, CLK, RST, 
        data_valid, P_DATA, test_si2, test_si1, test_so1, test_se );
  input [5:0] prescale;
  output [7:0] P_DATA;
  input RX_IN, PAR_EN, PAR_TYP, CLK, RST, test_si2, test_si1, test_se;
  output data_valid, test_so1;
  wire   dat_samp_en, enable, par_chk_en, par_err, strt_chk_en, strt_glitch,
         stp_chk_en, stp_err, deser_en, from_parity, sampled_bit, n1, n2, n3,
         n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n38, n39, n40, n41, n42, n45, n46, n47, n48, n49, n50;
  wire   [5:0] edge_cnt;
  wire   [3:0] bit_cnt;

  RX_FSM_test_1 U_FSM ( .RX_IN(RX_IN), .PAR_EN(PAR_EN), .edge_cnt({n5, 
        edge_cnt[4:3], n2, edge_cnt[1:0]}), .bit_cnt(bit_cnt), .par_err(
        par_err), .strt_glitch(strt_glitch), .stp_err(stp_err), .CLK(CLK), 
        .RST(n17), .prescale({prescale[5:4], n20, prescale[2:0]}), 
        .dat_samp_en(dat_samp_en), .enable(enable), .par_chk_en(par_chk_en), 
        .strt_chk_en(strt_chk_en), .stp_chk_en(stp_chk_en), .deser_en(deser_en), .data_valid(data_valid), .from_parity(from_parity), .test_si(test_si1), 
        .test_so(n42), .test_se(n48) );
  edge_bit_counter_test_1 U_edge_bit_counter ( .enable(enable), .CLK(CLK), 
        .RST(n19), .bit_cnt(bit_cnt), .edge_cnt(edge_cnt), .prescale({n11, n13, 
        n28, n10, n8, n21}), .PAR_EN(PAR_EN), .from_parity(from_parity), 
        .test_si2(test_si2), .test_si1(n40), .test_so2(n38), .test_so1(n39), 
        .test_se(n50) );
  data_sampling_test_1 U_data_sampling ( .dat_samp_en(dat_samp_en), .edge_cnt(
        {edge_cnt[5:4], n15, n3, edge_cnt[1:0]}), .RX_IN(RX_IN), .CLK(CLK), 
        .RST(n18), .prescale({n25, n14, prescale[3], n22, n23, n30}), 
        .sampled_bit(sampled_bit), .test_si(n42), .test_so(n41), .test_se(n49)
         );
  deserializer_test_1 U_deserializer ( .deser_en(deser_en), .sampled_bit(n16), 
        .CLK(CLK), .RST(n32), .P_DATA(P_DATA), .bit_cnt(bit_cnt), .PAR_EN(
        PAR_EN), .test_si2(n39), .test_si1(n41), .test_so1(n40), .test_se(n47)
         );
  parity_check_test_1 U_parity_check ( .par_chk_en(par_chk_en), .sampled_bit(
        sampled_bit), .PAR_TYP(PAR_TYP), .CLK(CLK), .RST(n33), .P_DATA({n46, 
        P_DATA[6:0]}), .par_err(par_err), .test_si(n38), .test_so(test_so1), 
        .test_se(n47) );
  strt_check U_strt_check ( .strt_chk_en(strt_chk_en), .sampled_bit(n6), 
        .strt_glitch(strt_glitch), .CLK(CLK), .RST(n33) );
  stop_check U_stop_check ( .stp_chk_en(stp_chk_en), .sampled_bit(n6), 
        .stp_err(stp_err), .CLK(CLK), .RST(n33) );
  NBUFFX2 U1 ( .INP(n34), .Z(n33) );
  DELLN1X2 U2 ( .INP(prescale[2]), .Z(n22) );
  INVX0 U3 ( .INP(edge_cnt[2]), .ZN(n1) );
  INVX0 U4 ( .INP(n1), .ZN(n2) );
  INVX0 U5 ( .INP(n1), .ZN(n3) );
  INVX0 U6 ( .INP(edge_cnt[5]), .ZN(n4) );
  INVX0 U7 ( .INP(n4), .ZN(n5) );
  DELLN1X2 U8 ( .INP(sampled_bit), .Z(n6) );
  INVX0 U9 ( .INP(n23), .ZN(n7) );
  INVX0 U10 ( .INP(n7), .ZN(n8) );
  INVX0 U11 ( .INP(n22), .ZN(n9) );
  INVX0 U12 ( .INP(n9), .ZN(n10) );
  INVX0 U13 ( .INP(n24), .ZN(n11) );
  INVX0 U14 ( .INP(prescale[4]), .ZN(n12) );
  INVX0 U15 ( .INP(n12), .ZN(n13) );
  INVX0 U16 ( .INP(n12), .ZN(n14) );
  INVX0 U17 ( .INP(edge_cnt[3]), .ZN(n26) );
  INVX0 U18 ( .INP(n26), .ZN(n15) );
  DELLN2X2 U19 ( .INP(sampled_bit), .Z(n16) );
  INVX0 U20 ( .INP(n31), .ZN(n17) );
  INVX0 U21 ( .INP(n31), .ZN(n18) );
  INVX0 U22 ( .INP(n35), .ZN(n31) );
  INVX0 U23 ( .INP(n31), .ZN(n19) );
  NBUFFX2 U24 ( .INP(n35), .Z(n32) );
  NBUFFX2 U25 ( .INP(RST), .Z(n35) );
  INVX0 U26 ( .INP(n27), .ZN(n20) );
  INVX0 U27 ( .INP(n29), .ZN(n21) );
  DELLN1X2 U28 ( .INP(prescale[1]), .Z(n23) );
  INVX0 U29 ( .INP(prescale[5]), .ZN(n24) );
  INVX0 U30 ( .INP(n24), .ZN(n25) );
  INVX0 U31 ( .INP(prescale[3]), .ZN(n27) );
  INVX0 U32 ( .INP(n27), .ZN(n28) );
  INVX0 U33 ( .INP(prescale[0]), .ZN(n29) );
  INVX0 U34 ( .INP(n29), .ZN(n30) );
  DELLN1X2 U35 ( .INP(RST), .Z(n34) );
  INVX0 U36 ( .INP(P_DATA[7]), .ZN(n45) );
  INVX0 U37 ( .INP(n45), .ZN(n46) );
  DELLN2X2 U38 ( .INP(test_se), .Z(n47) );
  DELLN2X2 U39 ( .INP(test_se), .Z(n48) );
  DELLN2X2 U40 ( .INP(test_se), .Z(n49) );
  DELLN2X2 U41 ( .INP(test_se), .Z(n50) );
endmodule


module UART_top ( fun_tx_clk, fun_rx_clk, scan_clk, test_mode, fun_rst, 
        scan_rst, TX_IN_P, TX_IN_V, RX_IN_S, prescale, TX_OUT_S, TX_OUT_V, 
        RX_OUT_P, RX_OUT_V, scan_en, scan_in_0, scan_out_0, scan_in_1, 
        scan_out_1, scan_in_2, scan_out_2 );
  input [7:0] TX_IN_P;
  input [5:0] prescale;
  output [7:0] RX_OUT_P;
  input fun_tx_clk, fun_rx_clk, scan_clk, test_mode, fun_rst, scan_rst,
         TX_IN_V, RX_IN_S, scan_en, scan_in_0, scan_in_1, scan_in_2;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, scan_out_0, scan_out_1, scan_out_2;
  wire   TX_OUT_S, TX_CLK, RX_CLK, RST, n1, n2, n3, n4, n5, n9, n12, n13, n14;
  assign scan_out_1 = TX_OUT_S;
  assign scan_out_0 = RX_OUT_P[7];

  mux2to1_1 TX_clk_mux ( .A(fun_tx_clk), .B(scan_clk), .sel(test_mode), .out(
        TX_CLK) );
  mux2to1_2 RX_clk_mux ( .A(fun_rx_clk), .B(scan_clk), .sel(n2), .out(RX_CLK)
         );
  mux2to1_0 rst_mux ( .A(fun_rst), .B(scan_rst), .sel(n3), .out(RST) );
  UART_TX_top_test_1 U_UART_TX ( .P_DATA(TX_IN_P), .PAR_EN(1'b0), .Data_Valid(
        TX_IN_V), .PAR_TYP(1'b0), .CLK(TX_CLK), .RST(n4), .TX_OUT(TX_OUT_S), 
        .busy(TX_OUT_V), .test_si2(scan_in_2), .test_si1(n9), .test_so1(
        scan_out_2), .test_se(n13) );
  UART_RX_top_test_1 U_UART_RX ( .RX_IN(RX_IN_S), .PAR_EN(1'b0), .PAR_TYP(1'b0), .prescale(prescale), .CLK(RX_CLK), .RST(n5), .data_valid(RX_OUT_V), .P_DATA(
        RX_OUT_P), .test_si2(scan_in_1), .test_si1(scan_in_0), .test_so1(n9), 
        .test_se(n12) );
  INVX0 U1 ( .INP(test_mode), .ZN(n1) );
  INVX0 U2 ( .INP(n1), .ZN(n2) );
  INVX0 U3 ( .INP(n1), .ZN(n3) );
  NBUFFX2 U4 ( .INP(RST), .Z(n5) );
  DELLN1X2 U5 ( .INP(RST), .Z(n4) );
  INVX1 U6 ( .INP(n14), .ZN(n12) );
  NBUFFX2 U7 ( .INP(scan_en), .Z(n13) );
  INVX0 U8 ( .INP(scan_en), .ZN(n14) );
endmodule

