`timescale 1ns / 1ps

module mux2(input logic [3:0]  data_1, data_2,
            input logic        s,
            output logic [3:0] outData);
            
    //assign outData like if s=1 outData=data_1, or if s=0 outData=data_2        
    assign outData = s ? data_1 : data_2;            
endmodule
