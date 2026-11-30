`timescale 1ns/1ns
`include "complementador_a_2.v"

module complementador_tb;

    reg [7:0] NUM_A;
    wire [7:0] C, S;

    complementador uut (NUM_A, S);

    initial begin

        $dumpfile("complementador.vcd");
        $dumpvars(0, complementador_tb);

        NUM_A = 8'b00000101; #10; 
        NUM_A = 8'b00001010; #10;
        NUM_A = 8'b00000001; #10;
        NUM_A = 8'b11111111; #10;
        NUM_A = 8'b00000000; #10;

        $display("Sim");
        $finish;
    end

endmodule