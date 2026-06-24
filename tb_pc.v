`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 22:45:01
// Design Name: 
// Module Name: tb_pc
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

module tb_pc;

reg clk;
reg reset;
wire [7:0] pc_out;

// Instantiate PC
pc uut (
    .clk(clk),
    .reset(reset),
    .pc_out(pc_out)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;   // Apply reset

    #10;
    reset = 0;   // Release reset

    #50;

    $stop;

end

endmodule
