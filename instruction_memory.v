
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.12.2026 19:20:01
// Design Name: 
// Module Name: instruction_memory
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


module instruction_memory(

      input  [7:0] address,
    output [7:0] instruction
);

reg [7:0] memory [0:255];

 integer i;
initial begin
    for (i = 0; i < 256; i = i + 1)
        memory[i] = 8'b00000000;
    memory[0] = 8'b00000001;
    memory[1] = 8'b00000010;
    memory[2] = 8'b00000011;
    memory[3] = 8'b00000100;
end


assign instruction = memory[address];

endmodule
