`timescale 1ns / 1ps

module tb_caseZ;

    logic [3:0] DATA_Z;
    logic [3:0] out_data_z;
    
    priority_z DUT(
        .DATA_Z(DATA_Z),
        .out_data_z(out_data_z)
    );
    
    initial begin
       #2;
       DATA_Z = 11;    //**it should be 8
       #10;
       DATA_Z = 3;    //**it should be 2
       #10
       DATA_Z = 1;    //**it should be 1
       #10
       DATA_Z = 7;    //**it should be 4
       #10
       DATA_Z = 0;    //**it should be 0
       #10
       $finish;
    end
    
endmodule
