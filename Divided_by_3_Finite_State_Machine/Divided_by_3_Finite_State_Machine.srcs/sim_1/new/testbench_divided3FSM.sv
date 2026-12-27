
`timescale 1ns / 1ps

module tb_divided3FSM;

    logic clk;
    logic rst;
    logic y;

    // DUT (Design Under Test)
    dividedby3FSM DUT (
        .clk(clk),
        .rst(rst),
        .y(y)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        // Initial values
        rst = 1;
        #10;
        rst = 0;

        // Observe FSM for 9 clock cycles
        repeat(9) begin
            @(posedge clk);
            #1;
            $display("Time=%0t | Reset=%b | y=%b",
                      $time, rst, y);
        end

        $finish;

    end

endmodule

