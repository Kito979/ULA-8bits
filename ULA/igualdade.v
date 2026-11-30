`ifndef IGUALDADE_V
`define IGUALDADE_V

module igualdade(NUM_A, NUM_B, S);
    
    input [7:0] NUM_A, NUM_B;
    output reg [7:0] S;
    
    always @(*) begin
        if (~(NUM_A[0] ^ NUM_B[0]) & ~(NUM_A[1] ^ NUM_B[1]) &
            ~(NUM_A[2] ^ NUM_B[2]) & ~(NUM_A[3] ^ NUM_B[3]) &
            ~(NUM_A[4] ^ NUM_B[4]) & ~(NUM_A[5] ^ NUM_B[5]) &
            ~(NUM_A[6] ^ NUM_B[6]) & ~(NUM_A[7] ^ NUM_B[7]))

            S = 8'd1;

        else
            S = 8'd0;
    end

endmodule

`endif 