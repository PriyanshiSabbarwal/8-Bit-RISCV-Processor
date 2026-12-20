`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 19:22:15
// Design Name: 
// Module Name: control_unit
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


module control_unit(

    input  [2:0] opcode,
    output reg alu_src,
    output reg reg_write,
    output reg mem_read,
    output reg mem_write,
    output reg [2:0] alu_op
);

always @(*) begin
    // Default values
    alu_src   = 0;
    reg_write = 0;
    mem_read  = 0;
    mem_write = 0;
    alu_op    = 3'b000;

    case (opcode)
        3'b000: begin // ADD
            reg_write = 1;
            alu_op = 3'b000;
        end

        3'b001: begin // SUB
            reg_write = 1;
            alu_op = 3'b001;
        end

        3'b010: begin // AND
            reg_write = 1;
            alu_op = 3'b010;
        end

        3'b011: begin // OR
            reg_write = 1;
            alu_op = 3'b011;
        end

        3'b100: begin // LOAD
            mem_read = 1;
            reg_write = 1;
        end

        3'b101: begin // STORE
            mem_write = 1;
        end
    endcase
end

endmodule
