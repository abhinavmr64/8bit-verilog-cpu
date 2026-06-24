`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.06.2026 16:11:39
// Design Name: 
// Module Name: cpu_top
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

module cpu_top(
    input clk,
    input reset
);

wire [7:0] pc_out;
wire [7:0] instruction;
wire [2:0] alu_ctrl;
wire [7:0] alu_result;

wire [7:0] a = 8'd10;
wire [7:0] b = 8'd5;

// Program Counter
pc pc_inst(
    .clk(clk),
    .reset(reset),
    .pc_out(pc_out)
);

// Instruction Memory
instr_mem imem_inst(
    .addr(pc_out),
    .instruction(instruction)
);

// Control Unit
control_unit cu_inst(
    .instruction(instruction),
    .alu_ctrl(alu_ctrl)
);

// ALU
alu alu_inst(
    .a(a),
    .b(b),
    .alu_ctrl(alu_ctrl),
    .result(alu_result)
);

endmodule