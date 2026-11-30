`ifndef CALCULOSUB_8BITS_V
`define CALCULOSUB_8BITS_V

`include "meiosub_fluxo.v"
`include "completosub_fluxo.v"

module calculosub (NUM_A, NUM_B, S);
    input [7:0] NUM_A, NUM_B;
    output [8:0] S;
    wire [6:0] C;
    
    meiosub S1(NUM_A[0], NUM_B[0], S[0], C[0]);
    completosub S2(NUM_A[1], NUM_B[1], S[1], C[0], C[1]);
    completosub S3(NUM_A[2], NUM_B[2], S[2], C[1], C[2]);
    completosub S4(NUM_A[3], NUM_B[3], S[3], C[2], C[3]);
    completosub S5(NUM_A[4], NUM_B[4], S[4], C[3], C[4]);
    completosub S6(NUM_A[5], NUM_B[5], S[5], C[4], C[5]);
    completosub S7(NUM_A[6], NUM_B[6], S[6], C[5], C[6]);
    completosub S8(NUM_A[7], NUM_B[7], S[7], C[6], S[8]);

endmodule

`endif 