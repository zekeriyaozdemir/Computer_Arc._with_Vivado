`timescale 1ns / 1ps

module tb_mux2_8;

    logic [7:0] d0, d1;
    logic        s;
    logic [7:0]  y;
    
    mux2_8 DUT(
        .d0(d0),
        .d1(d1),
        .s(s),
        .y(y)
    );
    
    initial begin 
        d0 = 8'h00;      d1 = 8'h11;      s = 0;
        #10;
        d0 = 8'h11;      d1 = 8'h99;      s = 1;
        #10;
        d0 = 8'h99;      d1 = 8'hFF;      s = 0;
        #10;
        d0 = 8'hFF;      d1 = 8'h00;      s = 1;
        #10; 
        $finish;
    end
    
    initial begin
        $monitor("s=%b | Y=%h", s, y);
    end
endmodule
