module control_unit(
    input zero,
    input [6:0] funct7,  //funct7 => instruction_word[31:25]
    input [2:0] funct3,  //funct3 => instruction_word[14:12]
    input [6:0] opcode,  //opcode => instruction_word[6:0]
    output reg pc_src , result_src, memwrite, alu_src, regwrite,
    output reg [2:0] alu_control,
    output reg [1:0] imm_src
);

endmodule