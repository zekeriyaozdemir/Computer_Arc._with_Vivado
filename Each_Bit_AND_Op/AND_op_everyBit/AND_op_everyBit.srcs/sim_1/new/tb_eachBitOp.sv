`timescale 1ns / 1ps


module tb_eachBitOp();
    
    logic [7:0] A,P;

    eachBitOperate DUT (
        .A(A),
        .P(P)
    );
    
    initial begin
    
        A = 8'b1111_1111;
        #10;
        A = 8'b1111_1110;
        #10;
        
        $finish;
    end    
    
endmodule
