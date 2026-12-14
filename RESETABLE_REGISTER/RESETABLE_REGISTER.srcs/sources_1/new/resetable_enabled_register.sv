`timescale 1ns / 1ps

//**Here is the resetable register sequential design with enable pin.
module flopenr(input logic        RESET,
               input logic          CLK,
               input logic           EN,
               input logic  [3:0]  d_in,
               output logic [3:0] q_out);
    
    //**Async. reset           
    always_ff@(posedge CLK, posedge RESET)
        if      (RESET) q_out <= 4'b0;
        else if    (EN) q_out <= d_in;   
                    
endmodule
