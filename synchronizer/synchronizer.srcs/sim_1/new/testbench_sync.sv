`timescale 1ns / 1ps

module tb_sync;

    logic CLK;              //**clock
    logic [3:0] d_in;       //**input
    logic [3:0] q_out;      //**output
    logic [3:0] node_1;     //**inter-wire

    sync DUT(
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
        d_in = 4'b0000;
        #10;
        d_in = 4'b0001;
        #10;
        d_in = 4'b0011;
        #10;
        d_in = 4'b0111;
        #10;
        d_in = 4'b1111;
        #10;
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t | CLK=%b | d_in=%b | q_out=%b",
                  $time, CLK, d_in, q_out);
    end
    
endmodule
