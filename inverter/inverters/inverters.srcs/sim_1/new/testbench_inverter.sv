`timescale 1ns / 1ps

module testbench_inverter;

    logic [7:0] a;
    logic [7:0] y;

    inverterFourBit DUT (
        .a(a),
        .y(y)
    );
    
    initial begin
        a = 8'b0000_0000;
        #10;
        a = 8'b0101_1111;
        #10;
        
        $finish;
    end
endmodule
