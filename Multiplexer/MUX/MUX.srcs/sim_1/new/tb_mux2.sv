`timescale 1ns / 1ps

module tb_mux2;
    
    logic [3:0] d0, d1;
    logic s;
    logic [3:0] y;
    
    mux2 DUT(
        .data_1(d0),
        .data_2(d1),
        .s(s),
        .outData(y)    
    );
    
    initial begin
        d0 = 4'b1010;   d1 = 4'b0101;
        s = 1;
        #10;
        s = 0;
        #10;
        $finish;
    end
endmodule
