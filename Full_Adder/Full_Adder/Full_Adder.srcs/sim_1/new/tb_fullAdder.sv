`timescale 1ns / 1ps

module tb_full_adder;

    logic in_1, in_2, Cin;  //Testbench inputs
    logic S, Cout;          //Testbench outputs
    
    //instantiate DUT
    full_adder DUT(
        .in_1(in_1),
        .in_2(in_2),
        .Cin(Cin),
        .S(S),
        .Cout(Cout)
    );
    
    initial begin
        in_1 = 0; in_2 = 0; Cin = 0;
        #10;
        CHECK_RESULT(0,0);
        in_1 = 0; in_2 = 0; Cin = 1;
        #10;
        CHECK_RESULT(1,0);
        in_1 = 0; in_2 = 1; Cin = 0;
        #10;
        CHECK_RESULT(1,0);
        in_1 = 0; in_2 = 1; Cin = 1;
        #10;
        CHECK_RESULT(0,1);        
        in_1 = 1; in_2 = 0; Cin = 0;
        #10;
        CHECK_RESULT(1,0);        
        in_1 = 1; in_2 = 0; Cin = 1;
        #10;
        CHECK_RESULT(0,1);   
        in_1 = 1; in_2 = 1; Cin = 0;
        #10;
        CHECK_RESULT(0,1);        
        in_1 = 1; in_2 = 1; Cin = 1;
        #10;
        CHECK_RESULT(1,1);
        $display("-----------------------------------");
        $display("--------ALL TEST COMPLETED!--------");
        $display("-----------------------------------");
                        
        $finish;
    end
    
    //Result cheacker
    task CHECK_RESULT(input logic expected_S, input logic expected_Cout);
            begin
                $display("%b %b %b | %b %b", in_1, in_2, Cin, S, Cout);
                
                if(S != expected_S || Cout != expected_Cout)
                    begin
                        $error("TEST FAILED!");
                    end
                else
                    begin
                        $display("TEST PASSED!");
                    end 
            end            
    endtask

endmodule
