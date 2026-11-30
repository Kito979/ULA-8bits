`ifndef FF_D_V
`define FF_D_V

`include "FF_JK.v"

module FF_D(D, CK, PR, CLR, Q, QB);
input D, PR, CLR, CK;
output Q, QB;

    FF_JK u(D, ~D, CK, ~PR, ~CLR, Q, QB);


endmodule

`endif 