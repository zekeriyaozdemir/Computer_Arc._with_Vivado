`timescale 1ns / 1ps

module fulladder(input logic  IN_1, IN_2, Cin,
                 input logic  Cin,
                 output logic Sum,
                 output logic Cout);
     
     //**Internal nodes
     logic node_1, node_2;
     
     //**Define full-adder boolean
     always_comb
        begin
            node_1 = IN_1 ^ IN_2;
            node_2 = IN_1 & IN_2;
            Sum     = node_1 ^ Cin;
            Cout    = node_2 | (node_1 & Cin);
        end
                 
endmodule
