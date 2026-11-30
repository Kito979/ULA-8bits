`ifndef AND_V
`define AND_V


module  AND (NUM_A, NUM_B, S);
    input [7:0] NUM_A, NUM_B;
    output [7:0] S;
    
    assign S[0] = NUM_A[0] & NUM_B[0];
    assign S[1] = NUM_A[1] & NUM_B[1];
    assign S[2] = NUM_A[2] & NUM_B[2];
    assign S[3] = NUM_A[3] & NUM_B[3];
    assign S[4] = NUM_A[4] & NUM_B[4];
    assign S[5] = NUM_A[5] & NUM_B[5];
    assign S[6] = NUM_A[6] & NUM_B[6];
    assign S[7] = NUM_A[7] & NUM_B[7];

endmodule

`endif 