
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 19:24:26
// Design Name: 
// Module Name: register_file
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


module register_file(

input clk,
    input reg_write,
    input [2:0] read_reg1,
    input [2:0] read_reg2,
    input [2:0] write_reg,
    input [7:0] write_data,
    output [7:0] read_data1,
    output [7:0] read_data2
);

reg [7:0] registers [0:7];
integer i;
initial begin
    for (i = 0; i < 8; i = i + 1)
        registers[i] = 8'b00000000;
    // Test ke liye kuch values
    registers[1] = 8'd10;
    registers[2] = 8'd20;
end

// Read operation
assign read_data1 = registers[read_reg1];
assign read_data2 = registers[read_reg2];

// Write operation
always @(posedge clk)
begin
    if (reg_write)
        registers[write_reg] <= write_data;
end

endmodule