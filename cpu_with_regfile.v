`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.06.2026 22:31:42
// Design Name: 
// Module Name: cpu_with_regfile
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


module cpu_with_regfile;

reg clk;
reg we;

reg [2:0] write_addr;
reg [7:0] write_data;

reg [2:0] read_addr1;
reg [2:0] read_addr2;

wire [7:0] read_data1;
wire [7:0] read_data2;

wire [7:0] alu_result;

// Register File
reg_file rf(
    .clk(clk),
    .we(we),
    .write_addr(write_addr),
    .write_data(write_data),
    .read_addr1(read_addr1),
    .read_addr2(read_addr2),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// ALU
alu alu_inst(
    .a(read_data1),
    .b(read_data2),
    .alu_ctrl(3'b000), // ADD
    .result(alu_result)
);

// Clock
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

    // Stop writing
    we = 0;

    // Read R1 and R2
    read_addr1 = 3'd1;
    read_addr2 = 3'd2;

    #20;

    $stop;

end

endmodule
