`timescale 1ns / 1ps

module half_adder(input logic in_1, in_2,
                  output logic S, Cout);
                  
    /*** Half adder is a combinational circuit that is used to 
     *** add two 1-bit inputs to generate two outputs sum and carry.
     ***/
    assign S = in_1 ^ in_2;     // The output S (sum) is in_1 XOR in_2.
    assign Cout = in_1 & in_2;  // The output Cout (carry out) is in_1 AND in_2. 
        
endmodule
