`timescale 1ns / 1ps

module mux4(input logic  [3:0] data_0, data_1, data_2, data_3,
            input logic  [1:0] S,
            output logic [3:0] outData);
            
    //Here is the Multiplexer 4:1, Four possible select and 1 output.
    assign outData =  S[1] ? (S[0] ? data_0 : data_1)       //11->data_0 , 10->data_1 , 01->data_2 , 00->data_3
                           : (S[0] ? data_2 : data_3);       
    
endmodule
