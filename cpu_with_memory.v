`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.06.2026 20:56:58
// Design Name: 
// Module Name: cpu_with_memory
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


module cpu_with_memory(

    input clk,
    input we,

    input [2:0] write_addr,
    input [7:0] write_data,

    input [2:0] read_addr1,
    input [2:0] read_addr2,

    input [7:0] mem_addr,

    output [7:0] read_data1,
    output [7:0] read_data2,
    output [7:0] alu_result,
    output [7:0] mem_read_data

);

reg_file rf(
    .clk(clk),
    .we(we),
    .write_addr(write_addr),
    .write_data(write_data),
    .read_addr1(read_addr1),
    .read_addr2(read_addr2),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

alu alu_inst(
    .a(read_data1),
    .b(read_data2),
    .alu_ctrl(3'b000),   // ADD
    .result(alu_result)
);

data_memory dm(
    .clk(clk),
    .we(1'b1),
    .addr(mem_addr),
    .write_data(alu_result),
    .read_data(mem_read_data)
);

endmodule