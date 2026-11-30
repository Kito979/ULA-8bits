`ifndef COMPLETOSOMA_FLUXO_V
`define COMPLETOSOMA_FLUXO_V


module completosoma (A, B, S, C, D);
    input A, B, C;
    output S, D;
    assign S = A^B^C;
    assign D = (B&C) | (A&C) | (A&B); 
endmodule

`endif 