`timescale 1ns / 1ps

//4-bit tristate buffer
module tristate_buffer(input logic [3:0] in_a,
                       input logic       en,
                       output tri [3:0]  tri_output);   //declared as tri because "tri" has three state 0, 1, and z.
                                                        //"z" means high-empedance, so not drive this wire.
       assign tri_output = en ? in_a : 4'bz;            //Tenary operator

endmodule
