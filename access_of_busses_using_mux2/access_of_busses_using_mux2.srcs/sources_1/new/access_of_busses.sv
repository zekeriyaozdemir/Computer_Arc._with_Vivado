`timescale 1ns / 1ps

module mux2_8(input logic  [7:0] d0, d1,
              input logic         s,
              output logic [7:0]  y);
              
    //Define LOW side d0 and d1, and HIGH d0 and d1          
    mux2  lowmux2(d0[3:0], d1[3:0], s, y[3:0]);
    mux2 highmux2(d0[7:4], d1[7:4], s, y[7:4]);              
endmodule
