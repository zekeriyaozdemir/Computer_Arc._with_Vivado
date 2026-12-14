`timescale 1ns / 1ps

module tb_flopr;

    logic       RESET;
    logic         CLK;
    logic [3:0]  d_in;
    logic [3:0] q_out;
    
    flop_r DUT(
        .RESET(RESET),
        .CLK(CLK),
        .d_in(d_in),
        .q_out(q_out)
    );
    
    // Clock generation: 10 ns period
    initial begin
        CLK = 0;
        forever #5 CLK=~CLK;
    end
    
    initial begin
        
        d_in = 4'b0000;     RESET=0;
        #2;
        
        d_in = 4'b1111;     RESET=1;
        #10;
        
        d_in = 4'b0101;     RESET=0;
        #10;
        
        d_in = 4'b1111;     RESET=1;
        #10;
        
        d_in = 4'b0011;     RESET=0;
        #10;
        
        d_in = 4'b1001;     RESET=0;
        #10;       
        
        $finish;
    end
    
    initial begin
        $monitor("Time=%t | RESET=%b | CLK=%b | input=%b | output=%b", $time, RESET, CLK, d_in, q_out);
    end
    
endmodule
