`include "calculosub_8bits.v"
`include "igualdade.v"

module maior_que (NUM_A, NUM_B, R);
    input [7:0] NUM_A, NUM_B;
    wire [7:0] s1;
    wire [8:0] s2;
    output reg R;

    igualdade S1(NUM_A, NUM_B, s1);
    calculosub S2(NUM_A, NUM_B, s2);

    always @(*) begin
        
        if(s1 == 0)
            R = ~s2[8];
        else
            R = 1'd0;
            
    end

endmodule