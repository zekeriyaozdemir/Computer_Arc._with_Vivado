`timescale 1ns / 1ps

module tristate(input logic  [3:0] d,
               input logic         s,
               output logic [3:0]  y);
               
     assign y = s ? d : 4'bzzzz;
     
endmodule
