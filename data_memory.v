`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.06.2026 14:43:37
// Design Name: 
// Module Name: data_memory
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


module data_memory(
    input clk,
    input we,
    input [7:0] addr,
    input [7:0] write_data,
    output [7:0] read_data
);

reg [7:0] memory [0:255];

always @(posedge clk)
begin
    if(we)
        memory[addr] <= write_data;
end

assign read_data = memory[addr];

endmodule
