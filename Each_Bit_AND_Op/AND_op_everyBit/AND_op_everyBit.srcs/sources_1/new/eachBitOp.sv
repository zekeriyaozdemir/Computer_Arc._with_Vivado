`timescale 1ns / 1ps

module eachBitOperate(input logic [31:0] A,
                      output logic P);
                      
       //Execute each bit XOR operation
       assign P = ^A;          
       /*
       that is simple than " P = A[31] ^ ... ^ A[0]; "
       !! When A includes odd number '1', conclusion is '1'.
       */     
endmodule
