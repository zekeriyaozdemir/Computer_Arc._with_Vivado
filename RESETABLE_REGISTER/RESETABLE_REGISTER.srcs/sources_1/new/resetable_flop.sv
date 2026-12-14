`timescale 1ns / 1ps

module flop_r(input logic          CLK,
              input logic        RESET,
              input logic  [3:0]  d_in,
              output logic [3:0] q_out);
              
    //**asynchronous reset  (if to prefer synchronous, just needing to remove 'posedge RESET')        
    always_ff@(posedge CLK, posedge RESET)
        if(RESET) q_out <= 4'b0;          //**when rising-edge of RESET output is 0.
        else      q_out <= d_in;          //**o.w. input conveys itself to the output. 
                 
endmodule
