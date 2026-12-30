`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 05:11:06 PM
// Design Name: 
// Module Name: regfile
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


module regfile (
    input logic clk,
    input logic we,
    input logic [4:0] rs1_addr, rs2_addr, rd_addr,
    input logic [31:0] rd_data,
    output logic [31:0] rs1_data, rs2_data
);

    logic [31:0] regs [32]; // unpacked array: 32 words of 32 bits
    
    //write logic
    always_ff @(posedge clk) begin
        if(we && rd_addr != 5'b0) begin
            regs[rd_addr] <= rd_data;
        end
    end
    
    //read logic
    always_comb begin
        rs1_data = (rs1_addr == 5'b0) ? 32'b0 : regs[rs1_addr];
        rs2_data = (rs2_addr == 5'b0) ? 32'b0 : regs[rs2_addr];    
    
    end

endmodule
