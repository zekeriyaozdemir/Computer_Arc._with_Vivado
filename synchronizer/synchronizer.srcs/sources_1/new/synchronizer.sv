`timescale 1ns / 1ps

//**On the rising edge of CLK, d_in is copied to node_1. 
//**At the same time, node_1 is copied to q_out.

module sync(input logic         CLK,
            input logic  [3:0] d_in,     
            output logic [3:0] q_out);

    logic [3:0] node_1;
    
    always_ff@(posedge CLK)
        begin
            node_1 <= d_in;  //**nonblocking  
            q_out  <= node_1;  //**nonblocking
        end                
            
endmodule
