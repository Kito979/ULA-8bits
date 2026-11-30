`timescale 1ns/1ns
`include "ULA.v"

module ULA_tb;

    reg [7:0] A, B;
    reg [2:0] code;
    wire [15:0] S;
    reg CK;


    ULA uut (A, B, code, S, CK);

    initial begin

        $dumpfile("ULA_tb.vcd");
        $dumpvars(0, ULA_tb);

        A = 8'd20;
        B = 8'd21;
        code = 3'b000; #30; //41

        A = 8'd20;
        B = 8'd21;
        code = 3'b001; #35; //-1 ou 65535

        A = 8'd20;
        B = 8'd21;
        code = 3'b010; #35; //420

        A = 8'd20;
        B = 8'd21;
        code = 3'b011; #35; //236

        A = 8'd20;
        B = 8'd21; 
        code = 3'b100; #35; //20

        A = 8'd20;
        B = 8'd21;
        code = 3'b101; #35; //0

        A = 8'd20;
        B = 8'd21; 
        code = 3'b110; #35; //0

        A = 8'd20;
        B = 8'd21;
        code = 3'b111; #35; //1

        $display("BRUNO BANANA");
        $finish;
    end

    initial begin 
        CK = 0;
        forever #5 CK = ~CK;
    end


endmodule