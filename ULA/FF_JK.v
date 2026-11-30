`ifndef FF_JK_V
`define FF_JK_V

module FF_JK(J, K, CK, PR, CLR, Q, QB);
input J, K, PR, CLR, CK;
output reg Q, QB;
always @(posedge CK) begin

     case ({PR, CLR})
        2'b00: begin
            Q  = 1'bx;
            QB = 1'bx;
        end
        2'b01: begin
            Q  = 1'b1;
            QB = 1'b0;
        end
        2'b10: begin
            Q  = 1'b0;
            QB = 1'b1;
        end
        2'b11: begin
        
        if({PR&CLR})
            case ({J, K})
                2'b00: begin
                    Q  = Q;
                    QB = QB;
                end
                2'b01: begin
                    Q  = 1'b0;
                    QB = 1'b1;
                end
                2'b10: begin
                    Q  = 1'b1;
                    QB = 1'b0;
                end
                2'b11: begin
                    Q  = ~Q;
                    QB = ~QB;
                end
            endcase
        end
    endcase
end

endmodule

`endif 