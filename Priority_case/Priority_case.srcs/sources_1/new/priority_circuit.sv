`timescale 1ns / 1ps

module priority_circuit(input logic  [3:0] DATA,
                        output logic [3:0] Q_OUT);
        
     always_comb
        if      (DATA[3]) Q_OUT=4'b1000;
        else if (DATA[2]) Q_OUT=4'b0100;
        else if (DATA[1]) Q_OUT=4'b0010;
        else if (DATA[0]) Q_OUT=4'b0001;   
        else              Q_OUT=4'b0000;  
endmodule
