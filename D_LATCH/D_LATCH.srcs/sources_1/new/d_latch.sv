`timescale 1ns / 1ps

//**Assign input, output, and clock 
module latch(input logic          CLK,
             input logic  [7:0]  D_in,
             output logic [7:0] Q_out);

//**Convey input to the output depending the clock
    always_latch
        if(CLK) Q_out <= D_in;             
             
endmodule
