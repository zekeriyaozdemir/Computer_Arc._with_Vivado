`timescale 1ns / 1ps

/******************************************************************************** 
 **** Here is the STRUCTURAL MODEL OF 4:1 MULTIPLEXER with using three mux2. **** 
 ********************************************************************************/
 
module mux4(input logic  [3:0] d0, d1, d2, d3,
            input logic  [1:0] s,
            output logic [3:0] y);
            
    logic [3:0] low, high;              //internal node that output for low and high mux2.
    
    //define sampling with mux2.
    mux2 low_mux(d0, d1, s[0], low);    //defining sampling for low_mux2.
    mux2 high_mux(d2, d3, s[0], high);  //defining sampling for high_mux2.
    mux2 final_mux(low, high, s[1], y); //low and high mux2 attached at the final_mux and to define output Y.
    
endmodule
