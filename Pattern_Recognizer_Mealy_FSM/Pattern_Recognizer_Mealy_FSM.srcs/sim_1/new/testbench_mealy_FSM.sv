`timescale 1ns / 1ps


module tb_mealy_FSM;
 
    logic clk, rst, a;
    logic y;
    
    mealy_FSM DUT(
        .clk(clk),
        .rst(rst),
        .a(a),
        .y(y)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #2 clk = ~clk;
    end
    
    // Test sequence
    initial begin

        // Initial values
        rst = 1;
        #2;
        rst = 0;

        a = 0; #2; //**nextstate S0
        a = 1; #2; //**nextstate S1
        a = 1; #2; //**nextstate S0
        a = 1; #2; //**nextstate S1
        a = 0; #2; //**nextstate S1
        $finish;

    end
endmodule
