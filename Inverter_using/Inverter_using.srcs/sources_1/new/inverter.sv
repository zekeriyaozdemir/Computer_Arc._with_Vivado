`timescale 1ns / 1ps

//**8-bit value reversing process
module inv(input logic  [7:0]  d_in,
           output logic [7:0] q_out);
           
     //**Use always combinational      
     always_comb
       q_out = ~d_in;  //**blocking-mode
          
endmodule
