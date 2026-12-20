
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 19:33:48
// Design Name: 
// Module Name: top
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


module top(


    input clk,
    input reset
);

wire [7:0] pc;
wire [7:0] instruction;
wire [7:0] read_data1;
wire [7:0] read_data2;
wire [7:0] alu_result;
wire [7:0] mem_data;
wire zero;

wire reg_write;
wire mem_read;
wire mem_write;
wire alu_src;
wire [2:0] alu_op;

program_counter PC (
    .clk(clk),
    .reset(reset),
    .pc(pc)
);

instruction_memory IM (
    .address(pc),
    .instruction(instruction)
);

control_unit CU (
    .opcode(instruction[7:5]),
    .alu_src(alu_src),
    .reg_write(reg_write),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .alu_op(alu_op)
);

register_file RF (
    .clk(clk),
    .reg_write(reg_write),
    .read_reg1(instruction[4:2]),
    .read_reg2({1'b0,instruction[1:0]}),
    .write_reg(instruction[4:2]),
    .write_data(mem_read ? mem_data : alu_result),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

alu ALU (
    .a(read_data1),
    .b(read_data2),
    .alu_op(alu_op),
    .result(alu_result),
    .zero(zero)
);

data_memory DM (
    .clk(clk),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .address(alu_result),
    .write_data(read_data2),
    .read_data(mem_data)
);

endmodule