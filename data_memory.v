`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 19:33:09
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
    input mem_read,
    input mem_write,
    input [7:0] address,
    input [7:0] write_data,
    output reg [7:0] read_data
);

reg [7:0] memory [0:255];

always @(posedge clk) begin
    if (mem_write)
        memory[address] <= write_data;
end

always @(*) begin
    if (mem_read)
        read_data = memory[address];
    else
        read_data = 8'b00000000;
end

endmodule