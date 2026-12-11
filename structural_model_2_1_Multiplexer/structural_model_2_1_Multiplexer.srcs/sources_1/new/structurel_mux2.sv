`timescale 1ns / 1ps

module structurel_mux2(input  logic [3:0] d0, d1,
                       input  logic        s,
                       output tri   [3:0]  y);
                       
    //Create tristate functions as t0 and t1, assign them all state possible                   
    tristate t0(d0, ~s, y);
    tristate t1(d1, s, y);
    
endmodule
