`timescale 1ns / 1ps

module tb_example;

//**logic definitions
    logic        clk, rst, y_expected;
    logic        a, b, c, y;
    logic [31:0] vectornum, errors;
    logic [3:0]  testvectors[8:0];

//**DUT function (using sillyfunction)
    sillyfunction DUT(
        .a(a), 
        .b(b), 
        .c(c), 
        .y(y)
    );

//**Clock configuration
    always
        begin
            clk = 1; #5; 
            clk = 0; #5;
        end

//**Starting test and load vectors
    initial 
        begin
            $readmemb("example.txt", testvectors);
            vectornum = 0;  errors = 0;
            rst = 1; #22; rst = 0;
        end

//**apply test vectors on rising edge of clock
    always@(posedge clk)
        begin
            #1; {a, b, c, y_expected} = testvectors[vectornum];
        end

//**Check results on falling edge of clock
    always@(negedge clk)
        if(~rst) 
        begin
            if(y !== y_expected) 
            begin
                $display("-------- Error --------");
                $display("Inputs: %b", {a, b, c});
                $display("Output = %b (Expected: %b)", y, y_expected);
                errors += 1;
            end
            vectornum += 1;
            if(testvectors[vectornum] === 4'bx) 
            begin
                $display("*********************************");
                $display("%0d tests completed with %0d errors.", vectornum, errors);
                $display("*********************************");
                $stop;
            end
        end   
endmodule
