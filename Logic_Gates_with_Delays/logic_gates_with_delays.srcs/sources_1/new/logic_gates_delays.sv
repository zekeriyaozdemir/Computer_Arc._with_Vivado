`timescale 1ns / 1ps

module logic_gates_delays(input  logic a, b, c,
                          output logic       y);

    logic ab, bb, cb, n1, n2, n3;   //internal wires 
    
    //NOT operations with 1ns delay.
    assign #1 {ab, bb, cb} = ~{a, b, c};   
    
    //AND operations with 2ns delay.  
    assign #2 n1 = ab & bb & cb;            
    assign #2 n2 =  a & bb & cb;    //n2 and n3 are more swift than n1                   
    assign #2 n3 = ab & bb &  c;    //because n2 and n3 have "a" and "c" wires
                                    //that are much more short reachable.
    //OR operations with 4ns delay.               
    assign #4  y = n1 | n2 | n3;                                
                     
endmodule
