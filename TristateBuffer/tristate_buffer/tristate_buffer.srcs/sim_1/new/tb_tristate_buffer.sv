`timescale 1ns / 1ps

module tb_tristate_buffer;

    logic [3:0] A;     //testbench 4-bit input 
    logic en;          //enable pin or bit   
    logic [3:0] Y;     //testbench output
    
    tristate_buffer DUT(
        .in_a(A),
        .en(en),
        .tri_output(Y)
    );
    //For instance, if LSB is "1" pass(drive) input to output.
    initial begin
        A = 4'b1010;    en = 0;
        #10;
        CHECK_STATE(4'bzzzz);
        A = 4'b1001;    en = 1;
        #10;
        CHECK_STATE(4'b1001);
        A = 4'b1000;    en = 0;
        #10;
        CHECK_STATE(4'bzzzz);
        A = 4'b1011;    en = 1;
        #10;
        CHECK_STATE(4'b1011);
        $display("-----------------------------------");
        $display("--------ALL TEST COMPLETED!--------");
        $display("-----------------------------------");
             
        $finish;
    end
    //Testing for "is output related to "en" ?"
    task CHECK_STATE(input logic [3:0] expected_Y);
        begin
            $display("INPUT: %b     ENABLE:%b", A, en);
            if(Y === expected_Y)
                begin
                    $display("TEST ACCOMPLISHED!");
                end
            else
                begin
                    $error("TEST FAILED!");
                end
        end
    endtask
endmodule
