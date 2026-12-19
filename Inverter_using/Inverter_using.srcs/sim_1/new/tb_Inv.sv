`timescale 1ns / 1ps

module tb_inv;

    logic [7:0] _I;
    logic [7:0] _O;
    
    inv DUT(
        .d_in(_I),
        .q_out(_O)
    );
    
    initial begin
        _I = 8'b0000_0101;  #10;
        _I = 8'b1111_0000;  #10;
        _I = 8'b1010_0000;  #10;
        _I = 8'b0000_1111;  #10;
        $finish;
    end
    
    initial begin
        $monitor("Time:%t\nINPUT:%b\nOUTPUT:%b\n", $time, _I, _O);
    end
endmodule
