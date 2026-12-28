`timescale 1ns / 1ps

//**output depends only current state

module moore_FSM(input logic clk,
                 input logic rst,
                 input logic a,
                 output logic y);
     //**Define state handle            
     typedef enum logic [1:0] {S0, S1, S2} stateType;           
     stateType state, nextstate;           
                 
     always_ff@(posedge clk, posedge rst)
        if(rst)  state <= S0;
        else     state <= nextstate;
        
     always_comb
        case(state)
            S0:    if(a) nextstate = S0;
                   else  nextstate = S1;
            S1:    if(a) nextstate = S2;
                   else  nextstate = S1;
            S2:    if(a) nextstate = S0;
                   else  nextstate = S1; 
            default:     nextstate = S0;
        endcase    
        
     //**output logic
     assign y = (state == S2);
endmodule
