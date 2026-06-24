`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.06.2026 20:41:28
// Design Name: 
// Module Name: tb_data_memory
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

module tb_data_memory;

reg clk;
reg we;
reg [7:0] addr;
reg [7:0] write_data;
wire [7:0] read_data;

data_memory uut(
    .clk(clk),
    .we(we),
    .addr(addr),
    .write_data(write_data),
    .read_data(read_data)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    // Write 25 into memory[3]
    we = 1;
    addr = 8'd3;
    write_data = 8'd25;

    #10;

    // Stop writing
    we = 0;

    // Read memory[3]
    addr = 8'd3;

    #10;

    // Write 50 into memory[5]
    we = 1;
    addr = 8'd5;
    write_data = 8'd50;

    #10;

    // Stop writing
    we = 0;

    // Read memory[5]
    addr = 8'd5;

    #20;

    $stop;

end

endmodule
