`timescale 1ns / 1ps

module tb_flop;

    logic     clk; //**clock
    logic [3:0] d; //**input
    logic [3:0] q; //**output

    flop DUT(
        .clk(clk),
        .d(d),
        .q(q)
    );
    
    // Clock generation: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin

        d = 4'b0000;
        #2;
        
        d = 4'b1010;
        #10;
        
        d = 4'b0101;
        #10;
        
        d = 4'b1111;
        #10;
        
        d = 4'b0011;
        #10;
        
        d = 4'b1001;
        #10;
        
        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | clk=%b | d=%b | q=%b",
                  $time, clk, d, q);
    end
    
endmodule