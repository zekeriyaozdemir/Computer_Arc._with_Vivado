`timescale 1ns / 1ps

module tb_mux4;

    logic [3:0] d0, d1, d2, d3;
    logic [1:0] s;
    logic [3:0] y;

    // Create module that will be testing
    mux4 DUT(
        .d0(d0),
        .d1(d1),
        .d2(d2),
        .d3(d3),
        .s(s),
        .y(y)
    );
    
    initial begin

        // Give entry values
        d0 = 4'b0001;
        d1 = 4'b0010;
        d2 = 4'b0100;
        d3 = 4'b1000;

        // Try all combinations
        s = 2'b00; #10;
        s = 2'b01; #10;
        s = 2'b10; #10;
        s = 2'b11; #10;

        $finish;
    end

    initial begin
        $monitor("s=%b | y=%b", s, y);
    end
    
endmodule
