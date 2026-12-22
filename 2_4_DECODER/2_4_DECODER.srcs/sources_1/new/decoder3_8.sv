`timescale 1ns / 1ps

module decoder2_4(input logic  [2:0] S,       //**Select case
                  output logic [7:0] Q_out);  //**Decoder out
    
    //**3:8 Decoder combination as case to select              
    always_comb
        case(S)
            3'b000:   Q_out = 8'b00000001;  //**Case 1
            3'b001:   Q_out = 8'b00000010;  //**Case 2
            3'b010:   Q_out = 8'b00000100;  //**Case 3
            3'b011:   Q_out = 8'b00001000;  //**Case 4
            3'b100:   Q_out = 8'b00010000;  //**Case 5
            3'b101:   Q_out = 8'b00100000;  //**Case 6
            3'b110:   Q_out = 8'b01000000;  //**Case 7
            3'b111:   Q_out = 8'b10000000;  //**Case 8
            default:  Q_out = 8'bxxxxxxxx;  //**Case default
        endcase           
endmodule
