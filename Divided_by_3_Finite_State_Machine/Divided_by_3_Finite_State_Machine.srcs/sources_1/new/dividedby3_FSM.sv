`timescale 1ns / 1ps

module dividedby3FSM(input logic clk,
                     input logic rst,
                     output logic y);
    //**Create enum
    typedef enum logic [1:0] 
    { 
        s0, s1, s2
    } stateType;
    
    //**Define states as sort of stateType
    stateType state, nextstate;    
    
    //**state register
    always_ff@(posedge clk, posedge rst)
        if(rst) state <= s0;
        else    state <= nextstate;
        
    //**next state logic
    always_comb
        case(state)
          s0:      nextstate = s1;
          s1:      nextstate = s2;
          s2:      nextstate = s0;
          default: nextstate = s0;
        endcase      
    
    //**output logic
    assign y = (state == s0);
                     
endmodule
