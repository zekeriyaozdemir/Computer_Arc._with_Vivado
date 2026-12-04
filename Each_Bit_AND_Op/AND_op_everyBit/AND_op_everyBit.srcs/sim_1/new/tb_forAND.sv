`timescale 1ns / 1ps

module tb_executeEachBitAND();
    
    logic [7:0] A;
    logic P;

    eachBitAND DUT (
        .A(A),
        .P(P)
    );
    
    initial begin
    
        A = 32'hFFFF;
        #10;
        A = 32'hAAFF;

        $finish;
    end    
    
endmodule
