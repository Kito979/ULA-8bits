`ifndef REGISTRADOR_16_V
`define REGISTRADOR_16_V

`include "FF_D.v"

module Registrador_16(D, CK, Q);
input [15:0] D;
input CK;
output [15:0] Q;
wire [15:0]QB;
genvar i;
generate
    
    for(i=0; i<16; i = i + 1) begin: teste

        FF_D u1(D[i], CK, 1'b0, 1'b0, Q[i], QB[i]);
    end
endgenerate

endmodule

`endif 