`timescale 1ns / 1ps

module RAC_4bit(input logic [3:0] IN_1, IN_2,
                input logic Cin,
                output logic [3:0] Sum,
                output logic Cout);
     
     //**amid values           
     logic C1, C2, C3;    
     
     //Calling full_adder
     fulladder F0(IN_1[0], IN_2[0], Cin, Sum[0], C1);
     fulladder F1(IN_1[1], IN_2[1], C1,  Sum[1], C2);
     fulladder F2(IN_1[2], IN_2[2], C2,  Sum[2], C3);
     fulladder F4(IN_1[3], IN_2[3], C3,  Sum[3], Cout);    
     
endmodule
