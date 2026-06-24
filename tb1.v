`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.05.2026 21:39:37
// Design Name: 
// Module Name: tb1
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

`timescale 1ns / 1ps

module tb_alu;

    // Inputs
    reg [7:0] a;
    reg [7:0] b;
    reg [2:0] alu_ctrl;

    // Output
    wire [7:0] result;

    // Instantiate the ALU
    alu uut (
        .a(a),
        .b(b),
        .alu_ctrl(alu_ctrl),
        .result(result)
    );

    initial begin

        // Test 1 : ADD
        a = 8'd10;
        b = 8'd5;
        alu_ctrl = 3'b000;
        #10;

        // Test 2 : SUB
        a = 8'd10;
        b = 8'd5;
        alu_ctrl = 3'b001;
        #10;

        // Test 3 : AND
        a = 8'd10;
        b = 8'd5;
        alu_ctrl = 3'b010;
        #10;

        // Test 4 : OR
        a = 8'd10;
        b = 8'd5;
        alu_ctrl = 3'b011;
        #10;

        // Test 5 : XOR
        a = 8'd10;
        b = 8'd5;
        alu_ctrl = 3'b100;
        #10;

        $finish;

    end

endmodule
