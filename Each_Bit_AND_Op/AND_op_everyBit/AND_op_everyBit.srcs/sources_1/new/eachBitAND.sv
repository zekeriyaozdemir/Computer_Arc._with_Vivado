`timescale 1ns / 1ps

module eachBitAND(input logic [7:0] A,
                      output logic P);
                      
       //Execute each bit AND operation
       assign P = &A;          
       /*
       that is simple than " P = A[/] & ... & A[0]; "
       */     
endmodule
