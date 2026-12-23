`timescale 1ns / 1ps

module tb_priorityCircuit;

    logic [3:0] DATA;  //**input
    logic [3:0] Q_OUT; //**output
    
    priority_circuit DUT(
        .DATA(DATA),
        .Q_OUT(Q_OUT)
    );

    initial begin
        #2;
        DATA = 1; #10;  //**priority 1
        DATA = 2; #10;  //**priority 2
        DATA = 4; #10;  //**priority 3
        DATA = 8; #10;  //**priority 4
        $finish;
    end
endmodule

