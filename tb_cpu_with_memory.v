`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.06.2026 21:46:51
// Design Name: 
// Module Name: tb_cpu_with_memory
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

module tb_cpu_with_memory;

reg clk;
reg we;

reg [2:0] write_addr;
reg [7:0] write_data;

reg [2:0] read_addr1;
reg [2:0] read_addr2;

reg [7:0] mem_addr;

wire [7:0] read_data1;
wire [7:0] read_data2;
wire [7:0] alu_result;
wire [7:0] mem_read_data;

cpu_with_memory uut(

    .clk(clk),
    .we(we),

    .write_addr(write_addr),
    .write_data(write_data),

    .read_addr1(read_addr1),
    .read_addr2(read_addr2),

    .mem_addr(mem_addr),

    .read_data1(read_data1),
    .read_data2(read_data2),

    .alu_result(alu_result),
    .mem_read_data(mem_read_data)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    // Write 10 into R1
    we = 1;
    write_addr = 3'd1;
    write_data = 8'd10;

    #10;

    // Write 5 into R2
    write_addr = 3'd2;
    write_data = 8'd5;

    #10;

    we = 0;

    // Read R1 and R2
    read_addr1 = 3'd1;
    read_addr2 = 3'd2;

    // Store ALU result into memory[4]
    mem_addr = 8'd4;

    #20;

    $stop;

end

endmodule
