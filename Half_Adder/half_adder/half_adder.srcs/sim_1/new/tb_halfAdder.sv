`timescale 1ns / 1ps

module tb_half_adder;

    logic A, B, S, Cout;
    
    half_adder DUT(
        .in_1(A),
        .in_2(B),
        .S(S),
        .Cout(Cout)
    );
    
    initial begin
        A = 0; B = 0;
        #10;
        A = 0; B = 1;
        #10;
        A = 1; B = 0;
        #10;
        A = 1; B = 1;
        #10;
        $finish;
    end
endmodule
