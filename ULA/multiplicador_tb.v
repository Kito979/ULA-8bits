`timescale 1ns/1ns
`include "multiplicador.v"

module multiplicador_tb;

    reg [7:0] NUM_A, NUM_B;
    wire [15:0] R;
    wire [63:0] P;
    wire [41:0] S;
    wire [55:0] C;

    multiplicador uut (NUM_A, NUM_B, R);

    initial begin

        $dumpfile("multiplicador_tb.vcd");
        $dumpvars(0, multiplicador_tb);

        // Teste 1
        NUM_A = 8'd3;
        NUM_B = 8'd5; #10;

        // Teste 2
        NUM_A = 8'd10;
        NUM_B = 8'd10; #10;

        // Teste 3
        NUM_A = 8'd15;
        NUM_B = 8'd15; #10;

        // Teste 4
        NUM_A = 8'd100;
        NUM_B = 8'd2; #10;

        // Teste 5
        NUM_A = 8'd255;
        NUM_B = 8'd255; #10;

        $display("SIM");
        $finish;
    end

endmodule