`include "calculo_8bits.v"
`include "calculosub_8bits.v"
`include "multiplicador.v"
`include "complementador_a_2.v"
`include "AND.v"
`include "igualdade.v"
`include "maior_que.v"
`include "menor_que.v"
`include "Registrador_8.v"
`include "Registrador_16.v"
`include "MUX.v"

module ULA (A, B, code, S, CK);
    input CK;
    input [7:0] A, B;
    input [2:0] code;
    output wire [15:0] S;
    wire [15:0] R;
    wire [8:0] resultado_soma, resultado_sub;
    wire [15:0] resultado_multi;
    wire [7:0] NUM_A, NUM_B, resultado_comp, resultado_and, resultado_igual;
    wire resultado_maior, resultado_menor;
    wire [15:0] soma_16, sub_16, multi_16, comp_16, and_16, igual_16, maior_16, menor_16;

    assign soma_16 = {7'b0, resultado_soma};
    assign sub_16 = {{7{resultado_sub[8]}}, resultado_sub[8:0]};
    assign multi_16 = resultado_multi;  
    assign comp_16 = {8'b0, resultado_comp};
    assign and_16 = {8'b0, resultado_and};
    assign igual_16 = {8'b0, resultado_igual};
    assign maior_16 = {15'b0, resultado_maior};
    assign menor_16 = {15'b0, resultado_menor};

    Registrador_8 S1(A, CK, NUM_A);
    Registrador_8 S2(B, CK, NUM_B);
    calculo S3(NUM_A, NUM_B, resultado_soma);
    calculosub S4(NUM_A, NUM_B, resultado_sub);
    multiplicador S5(NUM_A, NUM_B, resultado_multi);
    complementador S6(NUM_A, resultado_comp);
    AND S7(NUM_A, NUM_B, resultado_and);
    igualdade S8(NUM_A, NUM_B, resultado_igual);
    maior_que S9(NUM_A, NUM_B, resultado_maior);
    menor_que S10(NUM_A, NUM_B, resultado_menor);
    MUX S11(
        soma_16, sub_16, multi_16,
        comp_16, and_16, igual_16,
        maior_16, menor_16,
        code[0], code[1], code[2], R
    );
    Registrador_16 S12(R, CK, S);

endmodule