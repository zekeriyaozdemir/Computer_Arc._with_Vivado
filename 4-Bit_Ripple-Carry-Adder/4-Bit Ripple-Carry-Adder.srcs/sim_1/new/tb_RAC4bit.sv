`timescale 1ns / 1ps

module tb_RAC;

    logic [3:0] IN_1, IN_2; 
    logic Cin;

    logic [3:0] Sum;
    logic Cout;

    RAC_4bit DUT (
        .IN_1(IN_1),
        .IN_2(IN_2),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        IN_1 = 4'b0000; IN_2 = 4'b0000; Cin = 0;
        #10;

        IN_1 = 4'b0011; IN_2 = 4'b0101; Cin = 0;
        #10;

        IN_1 = 4'b1111; IN_2 = 4'b0001; Cin = 0;
        #10;

        IN_1 = 4'b1111; IN_2 = 4'b1111; Cin = 0;
        #10;

        IN_1 = 4'b1010; IN_2 = 4'b0101; Cin = 1;
        #10;

        IN_1 = 4'b1111; IN_2 = 4'b1111; Cin = 1;
        #10;

        $finish;

    end

endmodule
