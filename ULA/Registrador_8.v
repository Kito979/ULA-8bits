`ifndef REGISTRADOR_8_V
`define REGISTRADOR_8_V

`include "FF_D.v"

module Registrador_8(D, CK, Q);
input [7:0] D;
input CK;
output [7:0] Q;
wire [7:0]QB;
genvar i;
generate
    
    for(i=0; i<8; i = i + 1) begin: teste

        FF_D u1(D[i], CK, 1'b0, 1'b0, Q[i], QB[i]);
    end
endgenerate

endmodule

`endif 