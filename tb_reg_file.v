`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 21:47:16
// Design Name: 
// Module Name: tb_reg_file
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

module tb_reg_file;

reg clk;
reg we;
reg [2:0] read_addr1;
reg [2:0] read_addr2;
reg [2:0] write_addr;
reg [7:0] write_data;

wire [7:0] read_data1;
wire [7:0] read_data2;

reg_file uut (
    .clk(clk),
    .we(we),
    .read_addr1(read_addr1),
    .read_addr2(read_addr2),
    .write_addr(write_addr),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    we = 0;
    read_addr1 = 0;
    read_addr2 = 0;
    write_addr = 0;
    write_data = 0;

    // Write 25 into Register 3
    #10;
    we = 1;
    write_addr = 3;
    write_data = 25;

    #10;
    we = 0;

    // Read Register 3
    read_addr1 = 3;

    #10;

    // Write 50 into Register 5
    we = 1;
    write_addr = 5;
    write_data = 50;

    #10;
    we = 0;

    // Read Register 5
    read_addr2 = 5;

    #20;

    $stop;

end

endmodule