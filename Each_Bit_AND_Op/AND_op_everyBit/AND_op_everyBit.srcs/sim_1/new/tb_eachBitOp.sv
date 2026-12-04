`timescale 1ns / 1ps

module tb_eachBitOp();
    
    logic [31:0] A;
    logic P;

    eachBitOperate DUT (
        .A(A),
        .P(P)
    );
    
    initial begin
    
        A = 32'hFFFF;
        #10;
        A = 32'hAAAA;
        #10;
        A = 32'hEAFF;
        #10;
        
        $finish;
    end    
    
endmodule
