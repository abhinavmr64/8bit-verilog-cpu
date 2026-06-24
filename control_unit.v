`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 14:27:24
// Design Name: 
// Module Name: control_unit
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


module control_unit(
    input [7:0] instruction,
    output reg [2:0] alu_ctrl
);

always @(*)
begin
    case(instruction)

        8'h01: alu_ctrl = 3'b000; // ADD
        8'h02: alu_ctrl = 3'b001; // SUB
        8'h03: alu_ctrl = 3'b010; // AND
        8'h04: alu_ctrl = 3'b011; // OR
        8'h05: alu_ctrl = 3'b100; // XOR

        default: alu_ctrl = 3'b000;

    endcase
end

endmodule
