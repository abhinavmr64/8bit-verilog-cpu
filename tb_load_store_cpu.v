`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.06.2026 23:04:24
// Design Name: 
// Module Name: tb_load_store_cpu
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

module tb_load_store_cpu;

reg clk;

reg we;
reg [2:0] write_addr;
reg [7:0] write_data;

reg [2:0] read_addr1;
reg [2:0] read_addr2;

reg mem_we;
reg [7:0] mem_addr;

wire [7:0] read_data1;
wire [7:0] read_data2;
wire [7:0] alu_result;
wire [7:0] mem_read_data;

// DUT
load_store_cpu uut(

    .clk(clk),

    .we(we),
    .write_addr(write_addr),
    .write_data(write_data),

    .read_addr1(read_addr1),
    .read_addr2(read_addr2),

    .mem_we(mem_we),
    .mem_addr(mem_addr),

    .read_data1(read_data1),
    .read_data2(read_data2),

    .alu_result(alu_result),
    .mem_read_data(mem_read_data)
);

// Clock Generation
always #5 clk = ~clk;

initial begin

    clk = 0;

    we = 0;
    mem_we = 0;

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

    #10;

    // STORE
    mem_we = 1;
    mem_addr = 8'd4;

    #10;

    mem_we = 0;

    #10;

    // LOAD
    we = 1;
    write_addr = 3'd3;
    write_data = mem_read_data;

    #10;

    we = 0;

    // Read R3
    read_addr1 = 3'd3;

    #20;

    $stop;

end

endmodule
