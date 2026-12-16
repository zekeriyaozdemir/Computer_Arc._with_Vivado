`timescale 1ns / 1ps

module tb_latch;

    logic         CLK;
    logic [7:0]  D_in;
    logic [7:0] Q_out;
    
    latch DUT(
        .CLK(CLK),
        .D_in(D_in),
        .Q_out(Q_out)
    );
    
    //**Cretae forever clock 10ns
    initial begin
        CLK = 0;
        forever #5 CLK=~CLK;
    end
    
    initial begin
        D_in = 8'h00;   #2;
        D_in = 8'h11;   #10;
        D_in = 8'hFF;   #10;
        D_in = 8'hAA;   #10;
        $finish;
    end
    
    initial begin
        $monitor("Time=%t | D_in=%H | Q_out=%H", $time, D_in, Q_out);
    end
    
endmodule
