`timescale 1ns / 1ps


module eachBitOperate(input logic [7:0] A,
                      output logic [7:0] P);
                      
       //Execute each bit AND operation
       assign P = &A;          
       /*
       that is simple than " P = A[7] & ... & A[0]; "
       */     
endmodule
