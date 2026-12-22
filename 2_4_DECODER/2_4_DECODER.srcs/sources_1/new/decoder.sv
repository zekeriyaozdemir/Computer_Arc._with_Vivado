`timescale 1ns / 1ps

module decoder2_4(input logic  [1:0] S,       //**Select case
                  output logic [3:0] Q_out);  //**Decoder out
    
    //**2:4 Decoder combination as case to select              
    always_comb
        case(S)
            2'b00:   Q_out = 4'b0001;  //**Case 1
            2'b01:   Q_out = 4'b0010;  //**Case 2
            2'b10:   Q_out = 4'b0100;  //**Case 3
            2'b11:   Q_out = 4'b1000;  //**Case 4
            default: Q_out = 4'bxxxx;  //**Case default  
        endcase           
endmodule
