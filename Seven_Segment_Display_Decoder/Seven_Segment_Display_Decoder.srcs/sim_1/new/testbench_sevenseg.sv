`timescale 1ns / 1ps

module tb_sevenseg;
    
    logic [3:0] DATA;
    
    sevenseg DUT(
        .DATA(DATA),
        .segments(segments)
    );
    
    initial begin
        DATA = 4'b0001;   #2;  DATA = 4'b0100;  #2;
        DATA = 4'b0101;   #2;  DATA = 4'b0011;
        #2;
        DATA = 4'bzzzz;
        #6;
        DATA = 4'b0001;   #2;  DATA = 4'b1001;   #2;
        DATA = 4'b0010;   #2;  DATA = 4'b0011;
        #2;
        $finish;
    end
endmodule
