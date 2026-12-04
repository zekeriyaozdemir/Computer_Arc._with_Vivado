`timescale 1ns / 1ps

module tb_logicGates;

    logic [3:0] a,b,y1,y2,y3,y4,y5;
    
    logicGates DUT(
        .in_1(a),
        .in_2(b),
        .out_1(y1),
        .out_2(y2),
        .out_3(y3),
        .out_4(y4),
        .out_5(y5)
    );
    
    initial begin
        
        a = 4'b0000;    b = 4'b1111;
        #10;
        a = 4'b1010;    b = 4'b0000;
        #10;
       
        $finish;
    end
endmodule
