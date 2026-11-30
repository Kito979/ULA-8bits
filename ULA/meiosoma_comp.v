`ifndef MEIOSOMA_COMP_V
`define MEIOSOMA_COMP_V

module meiosoma (A, B, S, C);
    input A, B;
    output reg S, C;
    always @(*) begin
        if(A^B)
            S = 1;
        else
            S = 0;

        if(A&B)
            C = 1;
        else 
            C = 0;
    end
endmodule

`endif 