`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 10:25:24
// Design Name: 
// Module Name: inst_mem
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


module instr_mem(
    input [7:0] addr,
    output [7:0] instruction
);

reg [7:0] memory [0:255];

initial begin
  memory[0] = 8'h01;
memory[1] = 8'h02;
memory[2] = 8'h03;
memory[3] = 8'h04;
memory[4] = 8'h05;
end

assign instruction = memory[addr];

endmodule
