`timescale 1ns / 1ps

module flop(input logic      clk,
            input logic  [3:0] d,
            output logic [3:0] q);
            
    always_ff@(posedge clk) //**always statement to imply flip-flops (other commons  always_latch and  always_comb)
        q <= d;             //**non-blocking assignment (pronounced "q gets d")
        
endmodule
