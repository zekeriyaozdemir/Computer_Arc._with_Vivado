`timescale 1ns / 1ps

module logicGates(input logic [3:0] in_1, in_2,
                  output logic [3:0] out_1, out_2, out_3,
                                     out_4, out_5);
                                     
    /*Five different operating with two-input*/                                 
    assign out_1 = in_1 & in_2;     //AND 
    assign out_2 = in_1 | in_2;     //OR 
    assign out_3 = in_1 ^ in_2;     //XOR 
    assign out_4 = ~(in_1 | in_2);     //NOR 
    assign out_5 = ~(in_1 & in_2);     //NAND 
                                        
endmodule
