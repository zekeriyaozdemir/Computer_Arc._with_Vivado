`timescale 1ns / 1ps

module tb_logicGatesDelays;

    logic a, b, c;  //testbench inputs
    logic       y;       //testbench output
    
    // Internal signals for waveform observation
    logic ab, bb, cb;
    logic n1, n2, n3;
    
    logic_gates_delays DUT(
            .a(a),
            .b(b),
            .c(c),
            .y(y)
    );
    
    // Observe internal signals
    assign ab = DUT.ab;
    assign bb = DUT.bb;
    assign cb = DUT.cb;

    assign n1 = DUT.n1;
    assign n2 = DUT.n2;
    assign n3 = DUT.n3;    
     
    initial begin
        $display("Time | a b c | n1 n2 n3 | y");
        $monitor("%t | %b %b %b | %b  %b  %b  | %b",
                 $time, a, b, c, n1, n2, n3, y);

        // Initial values
        {a, b, c} = 3'b000;
        #15
        {a, b, c} = 3'b001;
        #15 
        {a, b, c} = 3'b010;
        #15 
        {a, b, c} = 3'b011;
        #15 
        {a, b, c} = 3'b100;
        #15 
        {a, b, c} = 3'b101;
        #15 
        {a, b, c} = 3'b110;
        #15 
        {a, b, c} = 3'b111;
        #15 
        
        $finish;
    end    
endmodule

/* ------- Output -------

  Time | a b c | n1 n2 n3 | y
     0 | 0 0 0 | x  x  x  | x
  2000 | 0 0 0 | x  0  0  | x
  3000 | 0 0 0 | 1  0  0  | x
  7000 | 0 0 0 | 1  0  0  | 1
 15000 | 0 0 1 | 1  0  0  | 1
 17000 | 0 0 1 | 1  0  1  | 1
 18000 | 0 0 1 | 0  0  1  | 1
 30000 | 0 1 0 | 0  0  1  | 1
 32000 | 0 1 0 | 0  0  0  | 1
 36000 | 0 1 0 | 0  0  0  | 0
 45000 | 0 1 1 | 0  0  0  | 0
 60000 | 1 0 0 | 0  0  0  | 0
 63000 | 1 0 0 | 0  1  0  | 0
 67000 | 1 0 0 | 0  1  0  | 1
 75000 | 1 0 1 | 0  1  0  | 1
 78000 | 1 0 1 | 0  0  0  | 1
 82000 | 1 0 1 | 0  0  0  | 0
 90000 | 1 1 0 | 0  0  0  | 0
105000 | 1 1 1 | 0  0  0  | 0

*/