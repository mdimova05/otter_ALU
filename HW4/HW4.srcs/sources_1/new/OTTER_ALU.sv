`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Cal Poly
// Engineer: Maria Dimova
// 
// Create Date: 04/28/2026 01:46:44 PM
// Design Name: 
// Module Name: OTTER_ALU
// Project Name: Otter ALU 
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


module OTTER_ALU(
    input [31:0] srcA,
    input [31:0] srcB,
    input [3:0] alu_fun,
    output logic [31:0] result);
    
    always_comb begin
        case(alu_fun)
            4'b0000: result = srcA + srcB; //add
            4'b1000: result = srcA - srcB; //sub
            4'b0110: result = srcA | srcB; //or
            4'b0111: result = srcA & srcB; //and
            4'b0100: result = srcA ^ srcB; //xor
            4'b0101: result = srcA >> srcB; //srl
            4'b0001: result = srcA << srcB; //sll
            4'b1101: result = $signed(srcA) >>> $signed(srcB); //sra
            4'b0010: result = $signed(srcA) < $signed(srcB); //slt
            4'b0011: result = srcA < srcB; //sltu
            4'b1001: result = srcA; //lui_copy
            default: result = 32'b0;
        endcase
    end
endmodule
