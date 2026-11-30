`include "meiosoma_comp.v"

module complementador (NUM_A, S);

    input [7:0] NUM_A;
    output [7:0] S;
    wire [7:0] C;

    meiosoma S1(~NUM_A[0], 1'b1, S[0], C[0]);
    meiosoma S2(~NUM_A[1], C[0], S[1], C[1]);
    meiosoma S3(~NUM_A[2], C[1], S[2], C[2]);
    meiosoma S4(~NUM_A[3], C[2], S[3], C[3]);
    meiosoma S5(~NUM_A[4], C[3], S[4], C[4]);
    meiosoma S6(~NUM_A[5], C[4], S[5], C[5]);
    meiosoma S7(~NUM_A[6], C[5], S[6], C[6]);
    meiosoma S8(~NUM_A[7], C[6], S[7], C[7]);

endmodule