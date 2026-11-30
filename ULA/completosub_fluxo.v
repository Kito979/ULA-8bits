`ifndef COMPLETOSUB_FLUXO_V
`define COMPLETOSUB_FLUXO_V


module completosub (A, B, S, C, D);
    input A, B, C;
    output S, D;
    assign S = A^B^C;
    assign D = (~A&B) | (~A&C) | (B&C);
endmodule

`endif 