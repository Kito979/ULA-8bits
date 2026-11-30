`include "meiosoma_comp.v"
`include "completosoma_fluxo.v"

module multiplicador (NUM_A, NUM_B, R);
    input [7:0] NUM_A, NUM_B;
    output [15:0] R;
    wire [63:0] P; 
    wire [55:0] C;
    wire [41:0] S;

    // B[0]
    assign P[0]  = NUM_A[0] & NUM_B[0]; // P00
    assign P[1]  = NUM_A[1] & NUM_B[0]; // P01
    assign P[2]  = NUM_A[2] & NUM_B[0]; // P02
    assign P[3]  = NUM_A[3] & NUM_B[0]; // P03
    assign P[4]  = NUM_A[4] & NUM_B[0]; // P04
    assign P[5]  = NUM_A[5] & NUM_B[0]; // P05
    assign P[6]  = NUM_A[6] & NUM_B[0]; // P06
    assign P[7]  = NUM_A[7] & NUM_B[0]; // P07

    // B[1]
    assign P[8]  = NUM_A[0] & NUM_B[1]; // P10
    assign P[9]  = NUM_A[1] & NUM_B[1]; // P11
    assign P[10] = NUM_A[2] & NUM_B[1]; // P12 
    assign P[11] = NUM_A[3] & NUM_B[1]; // P13
    assign P[12] = NUM_A[4] & NUM_B[1]; // P14
    assign P[13] = NUM_A[5] & NUM_B[1]; // P15
    assign P[14] = NUM_A[6] & NUM_B[1]; // P16
    assign P[15] = NUM_A[7] & NUM_B[1]; // P17

    // B[2]
    assign P[16] = NUM_A[0] & NUM_B[2]; // P20
    assign P[17] = NUM_A[1] & NUM_B[2]; // P21
    assign P[18] = NUM_A[2] & NUM_B[2]; // P22
    assign P[19] = NUM_A[3] & NUM_B[2]; // P23
    assign P[20] = NUM_A[4] & NUM_B[2]; // P24
    assign P[21] = NUM_A[5] & NUM_B[2]; // P25
    assign P[22] = NUM_A[6] & NUM_B[2]; // P26
    assign P[23] = NUM_A[7] & NUM_B[2]; // P27

    // B[3]
    assign P[24] = NUM_A[0] & NUM_B[3]; // P30
    assign P[25] = NUM_A[1] & NUM_B[3]; // P31
    assign P[26] = NUM_A[2] & NUM_B[3]; // P32
    assign P[27] = NUM_A[3] & NUM_B[3]; // P33
    assign P[28] = NUM_A[4] & NUM_B[3]; // P34
    assign P[29] = NUM_A[5] & NUM_B[3]; // P35
    assign P[30] = NUM_A[6] & NUM_B[3]; // P36
    assign P[31] = NUM_A[7] & NUM_B[3]; // P37

    // B[4]
    assign P[32] = NUM_A[0] & NUM_B[4]; // P40
    assign P[33] = NUM_A[1] & NUM_B[4]; // P41
    assign P[34] = NUM_A[2] & NUM_B[4]; // P42
    assign P[35] = NUM_A[3] & NUM_B[4]; // P43
    assign P[36] = NUM_A[4] & NUM_B[4]; // P44
    assign P[37] = NUM_A[5] & NUM_B[4]; // P45
    assign P[38] = NUM_A[6] & NUM_B[4]; // P46
    assign P[39] = NUM_A[7] & NUM_B[4]; // P47

    // B[5]
    assign P[40] = NUM_A[0] & NUM_B[5]; // P50
    assign P[41] = NUM_A[1] & NUM_B[5]; // P51
    assign P[42] = NUM_A[2] & NUM_B[5]; // P52
    assign P[43] = NUM_A[3] & NUM_B[5]; // P53
    assign P[44] = NUM_A[4] & NUM_B[5]; // P54
    assign P[45] = NUM_A[5] & NUM_B[5]; // P55
    assign P[46] = NUM_A[6] & NUM_B[5]; // P56
    assign P[47] = NUM_A[7] & NUM_B[5]; // P57

    // B[6]
    assign P[48] = NUM_A[0] & NUM_B[6]; // P60
    assign P[49] = NUM_A[1] & NUM_B[6]; // P61
    assign P[50] = NUM_A[2] & NUM_B[6]; // P62
    assign P[51] = NUM_A[3] & NUM_B[6]; // P63
    assign P[52] = NUM_A[4] & NUM_B[6]; // P64
    assign P[53] = NUM_A[5] & NUM_B[6]; // P65
    assign P[54] = NUM_A[6] & NUM_B[6]; // P66
    assign P[55] = NUM_A[7] & NUM_B[6]; // P67

    // B[7]
    assign P[56] = NUM_A[0] & NUM_B[7]; // P70
    assign P[57] = NUM_A[1] & NUM_B[7]; // P71
    assign P[58] = NUM_A[2] & NUM_B[7]; // P72
    assign P[59] = NUM_A[3] & NUM_B[7]; // P73
    assign P[60] = NUM_A[4] & NUM_B[7]; // P74
    assign P[61] = NUM_A[5] & NUM_B[7]; // P75
    assign P[62] = NUM_A[6] & NUM_B[7]; // P76
    assign P[63] = NUM_A[7] & NUM_B[7]; // P77

    // Resultado 0
    assign R[0] = P[0];

    // Resultado 1
    meiosoma S1(P[1], P[8], R[1], C[0]);

    // Resultado 2
    completosoma S2(P[2], P[9], S[0], P[16], C[1]);
    meiosoma S3(S[0], C[0], R[2], C[2]);

    // Resultado 3
    completosoma S4(P[3], P[10], S[1], P[17], C[3]);
    completosoma S5(S[1], P[24], S[2], C[1], C[4]);
    meiosoma S6(S[2], C[2], R[3], C[5]);

    // Resultado 4
    completosoma S7(P[4], P[11], S[3], P[18], C[6]);
    completosoma S8(S[3], P[25], S[4], P[32], C[7]);
    completosoma S9(S[4], C[3], S[5], C[4], C[8]);
    meiosoma S10(S[5], C[5], R[4], C[9]);

    // Resultado 5
    completosoma S11(P[5], P[12], S[6], P[19], C[10]);
    completosoma S12(S[6], P[26], S[7], P[33], C[11]);
    completosoma S13(S[7], P[40], S[8], C[6], C[12]);
    completosoma S14(S[8], C[7], S[9], C[8], C[13]);
    meiosoma S15(S[9], C[9], R[5], C[14]);

    // Resultado 6
    completosoma S16(P[6], P[13], S[10], P[20], C[15]);
    completosoma S17(S[10], P[27], S[11], P[34], C[16]);
    completosoma S18(S[11], P[41], S[12], P[48], C[17]);
    completosoma S19(S[12], C[10], S[13], C[11], C[18]);
    completosoma S20(S[13], C[12], S[14], C[13], C[19]);
    meiosoma S21(S[14], C[14], R[6], C[20]);

    // Resultado 7
    completosoma S22(P[7], P[14], S[15], P[21], C[21]);
    completosoma S23(S[15], P[28], S[16], P[35], C[22]);
    completosoma S24(S[16], P[42], S[17], P[49], C[23]);
    completosoma S25(S[17], P[56], S[18], C[15], C[24]);
    completosoma S26(S[18], C[16], S[19], C[17], C[25]);
    completosoma S27(S[19], C[18], S[20], C[19], C[26]);
    meiosoma S28(S[20], C[20], R[7], C[27]);

    // Resultado 8
    completosoma S29(P[15], P[22], S[21], P[29], C[28]);
    completosoma S30(S[21], P[36], S[22], P[43], C[29]);
    completosoma S31(S[22], P[50], S[23], P[57], C[30]);
    completosoma S32(S[23], C[21], S[24], C[22], C[31]);
    completosoma S33(S[24], C[23], S[25], C[24], C[32]);
    completosoma S34(S[25], C[25], S[26], C[26], C[33]);
    meiosoma S35(S[26], C[27], R[8], C[34]);

    // Resultado 9
    completosoma S36(P[23], P[30], S[27], P[37], C[35]);
    completosoma S37(S[27], P[44], S[28], P[51], C[36]);
    completosoma S38(S[28], P[58], S[29], C[28], C[37]);
    completosoma S39(S[29], C[29], S[30], C[30], C[38]);
    completosoma S40(S[30], C[31], S[31], C[32], C[39]);
    completosoma S41(S[31], C[33], R[9], C[34], C[40]);

    // Resultado 10
    completosoma S42(P[31], P[38], S[32], P[45], C[41]);
    completosoma S43(S[32], P[52], S[33], P[59], C[42]);
    completosoma S44(S[33], C[35], S[34], C[36], C[43]);
    completosoma S45(S[34], C[37], S[35], C[38], C[44]);
    completosoma S46(S[35], C[39], R[10], C[40], C[45]);

    // Resultado 11
    completosoma S47(P[39], P[46], S[36], P[53], C[46]);
    completosoma S48(S[36], P[60], S[37], C[41], C[47]);
    completosoma S49(S[37], C[42], S[38], C[43], C[48]);
    completosoma S50(S[38], C[44], R[11], C[45], C[49]);

    // Resultado 12
    completosoma S51(P[47], P[54], S[39], P[61], C[50]);
    completosoma S52(S[39], C[46], S[40], C[47], C[51]);
    completosoma S53(S[40], C[48], R[12], C[49], C[52]);

    // Resultado 13
    completosoma S54(P[55], P[62], S[41], C[50], C[53]);
    completosoma S55(S[41], C[51], R[13], C[52], C[54]);

    // Resultado 14
    completosoma S56(P[63], C[53], R[14], C[54], C[55]);

    // Resultado 15
    assign R[15] = C[55];

endmodule