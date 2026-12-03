`timescale 1ns / 1ps

module testbench_inverter;

    logic [3:0] a;
    logic [3:0] y;

    inverterFourBit DUT (
        .a(a),
        .y(y)
    );
    
    initial begin
        a = 4'b0000;
        #10;
        a = 4'b0101;
        #10;
        
        $finish;
    end
endmodule
