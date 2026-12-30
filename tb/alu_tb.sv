`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 10:47:32 AM
// Design Name: 
// Module Name: alu_tb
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

module alu_tb;
  import riscv_pkg::*;

  logic [31:0] a, b, result, expected_ans;
  alu_op_e     alu_op;
  logic        zero;
  int          errors = 0;

  alu dut (.*);   // connects ports to signals with matching names

  task automatic check(
    input alu_op_e     op,
    input logic [31:0] in_a, in_b, expected
  );
    //1. Drive a, b, and alu_op
    alu_op = op;
    a = in_a;
    b = in_b;
    expected_ans = expected;

    #1;
    
    if(result !== expected || zero !== (expected == 32'b0)) begin
        errors = errors + 1;
        $error("FAILURE with opcode: %s", op.name());
        $error("Expected: %h, Result: %h", expected, result);
    end
  endtask

  initial begin
    check(ALU_ADD, 32'hFFFF_FFFF, 32'd1, 32'd0);
    // the rest of your cases
    check(ALU_SUB, 32'd0, 32'd1, 32'hFFFF_FFFF);
    //shift left logical
    check(ALU_SLL, 32'd0, 32'd1, 32'd0);
    check(ALU_SLL, 32'b1, {{27{1'b0}}, {5{1'b1}}}, 32'h8000_0000);
    check(ALU_SLL, 32'd1, 32'b100_0000, 32'd1);
    
    //set less than (signed)
    check(ALU_SLT, 32'd1, 32'hFFFF_FFFF, 32'd0);
    check(ALU_SLT, 32'h8000_0000, 32'h7FFF_FFFF, 32'd1);
    check(ALU_SLT, ~(32'd42) + 1, 32'd42, 32'b1);
    check(ALU_SLT, 32'd42, 32'd42, 32'b0);

    
    //set less than unsigned
    check(ALU_SLTU, 32'd1, 32'hFFFF_FFFF, 32'd1);
    check(ALU_SLTU, ~(32'd42) + 1, 32'd42, 32'b0);
    
    //XOR
    check(ALU_XOR, 32'b1, 32'hFFFF, 32'h0000_FFFE);

    //shift right logical
    check(ALU_SRL, 32'h8000_0000, 32'h20, 32'h8000_0000);
    check(ALU_SRL, 32'h8000_0000, 32'd4, 32'h0800_0000);
    
    //shift right arithmetic (basically signed right shift)
    check(ALU_SRA, 32'h4000_0000, 32'h10, 32'h0000_4000);
    check(ALU_SRA, 32'h8000_0000, 32'h10, 32'hFFFF_8000);
    check(ALU_SRA, 32'h8000_0000, 32'h20, 32'h8000_0000);

    //or
    check(ALU_OR, -32'sd2, 32'b1111, -32'sd1);
    
    //and
    check(ALU_AND, -32'sd2, 32'b1111, 32'b1110);
    
    if (errors == 0) $display("PASS");
    else             $display("FAIL: %0d errors", errors);
    $finish;
  end
endmodule