`timescale 1ns / 1ps

module priority_z(input logic  [3:0] DATA_Z,
                  output logic [3:0] out_data_z);
     
     always_comb
        casez(DATA_Z)
            4'b1???:  out_data_z = 4'b1000;
            4'b01??:  out_data_z = 4'b0100;
            4'b001?:  out_data_z = 4'b0010;
            4'b0001:  out_data_z = 4'b0001;
            default:  out_data_z = 4'b0000;
        endcase             
endmodule
