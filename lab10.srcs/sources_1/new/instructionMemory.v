module instructionMemory #(
    parameter OPERAND_LENGTH = 31
)(
    input [OPERAND_LENGTH:0] instAddress,
    output reg [31:0] instruction
);
    reg [7:0] memory [0:255]; // Byte-addressable memory

    // Task 3: Load your hex instructions here
    initial begin
        // Example: If first instruction is 'li sp, 0x7FFFFC'
        // These values represent the machine code bytes
        {memory[3], memory[2], memory[1], memory[0]} = 32'h7FFFF137; 
        // ... add the rest of your machine code here ...
    end

    // Fetch logic: Memory is byte-addressed, but instructions are 32-bit
    always @(*) begin
        instruction = {memory[instAddress+3], memory[instAddress+2], 
                       memory[instAddress+1], memory[instAddress]};
    end
endmodule