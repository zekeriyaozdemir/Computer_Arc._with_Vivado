`timescale 1ns / 1ps


module sillyFunction(input logic a,b,c,
                     output logic k,l,m,
                     output logic y);
    
    assign k = ~a & ~b & ~c;  
    assign l =  a & ~b & ~c;  
    assign m =  a & ~b &  c;                   
    assign y = k | l | m;      
                                 
endmodule
