`include "calculosub_8bits.v"

module menor_que (NUM_A, NUM_B, R);
    input [7:0] NUM_A, NUM_B;
    wire [8:0] S;
    output R;

    calculosub S1(NUM_A, NUM_B, S);

    assign R = S[8];

endmodule