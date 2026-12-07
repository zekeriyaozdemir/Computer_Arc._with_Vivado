`timescale 1ns / 1ps

module full_adder(input logic in_1, in_2, Cin,
                  output logic S, Cout);
    /* Full adder is used to add three 1-bit inputs to generate
    * two outputs sum and carry. 
    */              
    logic P, G;
    assign P = in_1 ^ in_2;
    assign G = in_1 & in_2;
    
    assign S = P ^ Cin;
    assign Cout = G | (P & Cin);
    
endmodule
