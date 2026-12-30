`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: James Redell
// 
// Create Date: 12/25/2026 03:32:35 PM
// Design Name: 
// Module Name: alu
// Project Name: 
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


module alu
        import riscv_pkg::*;
(
    input logic [31:0]  a, b,
    input alu_op_e   alu_op,
    output logic [31:0] result,
    output logic        zero    
);

    assign zero = ~|result;

    always_comb begin
        result = 32'd0;
        unique case (alu_op)
            ALU_ADD:    result = a + b;
            ALU_SUB:    result = a - b;
            ALU_SLL:    result = a << b[4:0];
            ALU_SLT:    result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
            ALU_SLTU:   result = (a < b) ? 32'd1 : 32'd0;
            ALU_XOR:    result = a ^ b;
            ALU_SRL:    result = $signed(a) >> b[4:0];
            ALU_SRA:    result = $signed(a) >>> b[4:0];
            ALU_OR :    result = a | b;
            ALU_AND:    result = a & b;
            default:    result = 0;
        endcase
    end    
endmodule
