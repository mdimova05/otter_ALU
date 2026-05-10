`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Maria Dimova
// 
// Create Date: 04/28/2026 11:13:08 PM
// Design Name: 
// Module Name: ALU_TB
// Project Name: Otter ALU test bench
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ALU_TB();
    logic [31:0] srcA, srcB;
    logic [3:0] alu_fun;
    logic [31:0] result;
    
    OTTER_ALU uut(
        .srcA(srcA),
        .srcB(srcB),
        .alu_fun(alu_fun),
        .result(result));
        
    initial begin
    
    //add
    alu_fun = 4'b0000;
    srcA = 32'hA50F96C3;
    srcB = 32'h5AF0693C;
    #10;
    
    srcA = 32'h84105F21;
    srcB = 32'h7B105FDE;
    #10;
    
    srcA = 32'hFFFFFFFF;
    srcB = 32'h00000001;
    #10;
    
    //sub
    alu_fun = 4'b1000;
    srcA = 32'h00000000;
    srcB = 32'h00000001;
    #10;
    
    srcA = 32'hAA806355;
    srcB = 32'h550162AA;
    #10;
    
    srcA = 32'h550162AA;
    srcB = 32'hAA806355;
    #10;
    
    //and
    alu_fun = 4'b0111;
    srcA = 32'hA55A00FF;
    srcB = 32'h5A5AFFFF;
    #10;
    
    srcA = 32'hC3C3F966;
    srcB = 32'hFF669F5A;
    #10;
    
    //OR
    alu_fun = 4'b0110;
    srcA = 32'h9A9AC300;
    srcB = 32'h65A3CC0F;
    #10;
    
    srcA = 32'hC3C3F966;
    srcB = 32'hFF669F5A;
    #10;
    
    //XOR
    alu_fun = 4'b0100;
    srcA = 32'hAA5500FF;
    srcB = 32'h5AA50FF0;
    #10;
    
    srcA = 32'hA5A56C6C;
    srcB = 32'hFF00C6FF;
    #10;
    
    //SRL
    alu_fun = 4'b0101;
    srcA = 32'h805A6CF3;
    srcB = 32'h00000010;
    #10;
    
    srcA = 32'h705A6CF3;
    srcB = 32'h00000005;
    #10;
    
    srcA = 32'h805A6CF3;
    srcB = 32'h00000000;
    #10;
    
    srcA = 32'h805A6CF3;
    srcB = 32'h00000100;
    #10;
    
    //sll
    alu_fun = 4'b0001;
    srcA = 32'h805A6CF3;
    srcB = 32'h00000010;
    #10;
    
    srcA = 32'h805A6CF3;
    srcB = 32'h00000005;
    #10;
    
    srcA = 32'h805A6CF3;
    srcB = 32'h00000100;
    #10;
    
    //sra
    alu_fun = 4'b1101;
    srcA = 32'h805A6CF3;
    srcB = 32'h00000010;
    #10;
    
    srcA = 32'h705A6CF3;
    srcB = 32'h00000005;
    #10;
    
    srcA = 32'h805A6CF3;
    srcB = 32'h00000000;
    #10;
    
    srcA = 32'h805A6CF3;
    srcB = 32'h00000100;
    #10;
    
    //slt 
    alu_fun = 4'b0010;
    srcA = 32'h7FFFFFFF;
    srcB = 32'h80000000;
    #10;
    
    srcA = 32'h80000000;
    srcB = 32'h00000001;
    #10;
    
    srcA = 32'h00000000;
    srcB = 32'h00000000;
    #10;
    
    srcA = 32'h55555555;
    srcB = 32'h55555555;
    #10;
    
    //sltu
    alu_fun = 4'b0011;
    srcA = 32'h7FFFFFFF;
    srcB = 32'h80000000;
    #10;
    
    srcA = 32'h80000000;
    srcB = 32'h00000001;
    #10;
    
    srcA = 32'h00000000;
    srcB = 32'h00000000;
    #10;
    
    srcA = 32'h55AA55AA;
    srcB = 32'h55AA55AA;
    #10;
    
    //lui copy 
    alu_fun = 4'b1001;
    srcA = 32'h01234567;
    srcB = 32'h76543210;
    #10;
    
    srcA = 32'hFEDCBA98;
    srcB = 32'h89ABCDEF;
    #10;
    
    $finish;
    end
   
endmodule
