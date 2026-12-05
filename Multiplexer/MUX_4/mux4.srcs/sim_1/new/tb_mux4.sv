`timescale 1ns / 1ps

module tb_mux4;
    
    logic [3:0] data_0, data_1, data_2, data_3;
    logic [1:0] s;
    logic [3:0] outData;
    
    mux4 DUT(
        .data_0(data_0),
        .data_1(data_1),    
        .data_2(data_2),    
        .data_3(data_3),    
        .S(s),
        .outData(outData)
    );
    
    initial begin
    //1.case -- s->00
        data_0 = 4'b0001;   //0x01
        data_1 = 4'b0011;   //0x03        
        data_2 = 4'b0111;   //0x07
        data_3 = 4'b1111;   //0x0F       
        s = 2'b00;
        #10;
    //2.case -- s->01        
        data_0 = 4'b1000;   //0x08
        data_1 = 4'b1100;   //0x0C        
        data_2 = 4'b1110;   //0x0E
        data_3 = 4'b1111;   //0x0F       
        s = 2'b01;
        #10;
    //3.case -- s->10                
        data_0 = 4'b0001;
        data_1 = 4'b0011;           
        data_2 = 4'b0111;
        data_3 = 4'b1111;    
        s = 2'b10;
        #10;
    //4.case -- s->11                        
        data_0 = 4'b1000;
        data_1 = 4'b1100;           
        data_2 = 4'b1110;
        data_3 = 4'b1111;      
        s = 2'b11;
        #10;
        $finish;
    end
endmodule
