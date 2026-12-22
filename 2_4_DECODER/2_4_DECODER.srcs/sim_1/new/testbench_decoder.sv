`timescale 1ns / 1ps

module tb_decoder3_8;

    logic [3:0] S;      //**select
    logic [7:0] Q_out;  //**decoder out
    
    decoder3_8 DUT(
        .S(S),
        .Q_out(Q_out)
    );
    
    initial begin
        #2;
        S = 3'b000;   #10;
        S = 3'b001;   #10;
        S = 3'b010;   #10;
        S = 3'b011;   #10;
        S = 3'b100;   #10;
        S = 3'b101;   #10;
        S = 3'b110;   #10;
        S = 3'b111;   #10;     
        $finish;
    end
    
    initial begin
        $monitor("Time: %-2t | SELECT: %b | OUT: %b", $time, S, Q_out);
    end
    
endmodule
