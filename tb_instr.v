`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 10:44:39
// Design Name: 
// Module Name: tb_instr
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

module tb_instr_mem;

reg [7:0] addr;
wire [7:0] instruction;

instr_mem uut(
    .addr(addr),
    .instruction(instruction)
);

initial begin

    addr = 0;
    #10;

    addr = 1;
    #10;

    addr = 2;
    #10;

    addr = 3;
    #10;

    addr = 4;
    #10;

    $stop;

end

endmodule