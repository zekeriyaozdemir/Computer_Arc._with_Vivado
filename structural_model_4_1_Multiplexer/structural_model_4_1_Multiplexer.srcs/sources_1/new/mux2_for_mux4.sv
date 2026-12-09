`timescale 1ns / 1ps

module mux2(input logic  [3:0] A, B,
            input logic        S,
            output logic [3:0] Y);
            
     assign Y = S ? B : A;           
     
endmodule
