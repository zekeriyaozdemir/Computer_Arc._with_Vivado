`timescale 1ns / 1ps

module inverterFourBit(input logic [3:0] a,
                       output logic [3:0] y);
        assign y = ~a;               
                   
endmodule
