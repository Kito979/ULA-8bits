module MUX (D0, D1, D2, D3, D4, D5, D6, D7, S0, S1, S2, S);

    input [15:0] D0, D1, D2, D3, D4, D5, D6, D7;
    input S0, S1, S2;
    output reg [15:0] S;

    always @(*) begin

        if(~S0 & ~S1 & ~S2) 
            S = D0;

        else if(S0 & ~S1 & ~S2) 
            S = D1;

        else if(~S0 & S1 & ~S2)
            S = D2;
        
        else if(S0 & S1 & ~S2) 
            S = D3;
        
        else if(~S0 & ~S1 & S2)
            S = D4;
       
        else if(S0 & ~S1 & S2)
            S = D5;
       
        else if(~S0 & S1 & S2)
            S = D6;
       
        else if(S0 & S1 & S2) 
            S = D7;
        
        else 
            S = 16'b0;

    end

endmodule