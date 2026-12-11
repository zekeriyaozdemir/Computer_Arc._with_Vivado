`timescale 1ns / 1ps

module tb_trisate_mux2;
    
    logic [3:0] d0, d1; //**inputs define
    logic        s;     //**enable input define
    logic [3:0]  y;     //**output define
    
    //extern structurel  2:1 multiplexer 
    structurel_mux2 DUT(
        .d0(d0),
        .d1(d1),
        .s(s),
        .y(y)
    );
    
    initial begin 

        d0 = 4'b0000;      d1 = 4'b1010;      s = 0;
        #10;
        d0 = 4'b0000;      d1 = 4'b1011;      s = 1;
        #10;
        d0 = 4'b0000;      d1 = 4'b1100;      s = 0;
        #10;
        d0 = 4'b0000;      d1 = 4'b1101;      s = 1;
        #10;
 
        $finish;
    end
    
    initial begin
        $monitor("s=%b | y=%b", s, y);
    end
    
endmodule
