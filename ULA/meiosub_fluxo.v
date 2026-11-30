`ifndef MEIOSUB_COMP_V
`define MEIOSUB_COMP_V

module meiosub(A, B, S, C);
    input A, B;
    output S, C;
    assign S = A^B;
    assign C = ~A&B;
endmodule

`endif 