`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 14:28:52
// Design Name: 
// Module Name: tb_control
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

`timescale 1ns/1ps

module tb_control_unit;

reg [7:0] instruction;
wire [2:0] alu_ctrl;

control_unit uut(
    .instruction(instruction),
    .alu_ctrl(alu_ctrl)
);

initial begin

    instruction = 8'h01;
    #10;

    instruction = 8'h02;
    #10;

    instruction = 8'h03;
    #10;

    instruction = 8'h04;
    #10;

    instruction = 8'h05;
    #10;

    $stop;

end

endmodule
