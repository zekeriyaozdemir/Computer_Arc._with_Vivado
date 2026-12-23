`timescale 1ns / 1ps
 
module priority_casez(input logic  [3:0] DATA_Z,
                      output logic [3:0] Q_OUT_Z);
                      
      always_comb
        casez(DATA_Z)
            4'b1???:   Q_OUT_Z = 4'b1000;
            4'b01??:   Q_OUT_Z = 4'b0100;
            4'b001?:   Q_OUT_Z = 4'b0010;
            4'b0001:   Q_OUT_Z = 4'b0001;
            default:   Q_OUT_Z = 4'b0000;
        endcase         
endmodule
