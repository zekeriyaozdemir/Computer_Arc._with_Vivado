`timescale 1ns / 1ps

module tb_priority_Z;

        logic [3:0] DATA_Z;
        logic [3:0] Q_OUT_Z;
        
        priority_casez DUT(
            .DATA_Z(DATA_Z),
            .Q_OUT_Z(Q_OUT_Z)
        );
        
        initial begin
            #2;
            DATA_Z = 1;  #10;
            DATA_Z = 2;  #10;
            DATA_Z = 4;  #10;
            DATA_Z = 8;  #10;
            DATA_Z = 15;  #10;
            $finish;
        end
endmodule
