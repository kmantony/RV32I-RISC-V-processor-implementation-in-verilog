module instruction_memory (
    input rst,
    input [31:0] program_counter,
    output wire [31:0] instruction_word
);
    reg [31:0] ins_memory [0:39];

    assign instruction_word = (program_counter < 32'd157) ? ins_memory[program_counter[31:2]] : 32'h00000013; 
    //when pc>157 => No Operation since program_counter[156] corresponds to ins_memory[40] and 
    //if pc[31:0] is given it will increament like 0,4,8,.. rather than 0,1,2.. as pc is increamented by 4

    //predefined instructions
    always @ (rst) begin

        // Register-Register ALU 
        ins_memory[ 0] = 32'h00940333; // add   t1, s0, s1
        ins_memory[ 1] = 32'h40940333; // sub   t1, s0, s1
        ins_memory[ 2] = 32'h00941333; // sll   t1, s0, s1
        ins_memory[ 3] = 32'h00942333; // slt   t1, s0, s1
        ins_memory[ 4] = 32'h00943333; // sltu  t1, s0, s1
        ins_memory[ 5] = 32'h00944333; // xor   t1, s0, s1
        ins_memory[ 6] = 32'h00945333; // srl   t1, s0, s1
        ins_memory[ 7] = 32'h40945333; // sra   t1, s0, s1
        ins_memory[ 8] = 32'h00946333; // or    t1, s0, s1
        ins_memory[ 9] = 32'h00947333; // and   t1, s0, s1

        // I-Type (Immediate ALU) 
        ins_memory[10] = 32'h00440313; // addi  t1, s0, 4
        ins_memory[11] = 32'h00442313; // slti  t1, s0, 4
        ins_memory[12] = 32'h00443313; // sltiu t1, s0, 4
        ins_memory[13] = 32'h00444313; // xori  t1, s0, 4
        ins_memory[14] = 32'h00446313; // ori   t1, s0, 4
        ins_memory[15] = 32'h00447313; // andi  t1, s0, 4
        ins_memory[16] = 32'h00441313; // slli  t1, s0, 4
        ins_memory[17] = 32'h00445313; // srli  t1, s0, 4
        ins_memory[18] = 32'h40445313; // srai  t1, s0, 4

        // U-Type (Upper Immediates) 
        ins_memory[19] = 32'h12345337; // lui   t1, 0x12345
        ins_memory[20] = 32'h12345317; // auipc t1, 0x12345

        // I-Type (Loads) 
        ins_memory[21] = 32'h00440303; // lb    t1, 4(s0)
        ins_memory[22] = 32'h00441303; // lh    t1, 4(s0)
        ins_memory[23] = 32'h00442303; // lw    t1, 4(s0)
        ins_memory[24] = 32'h00444303; // lbu   t1, 4(s0)
        ins_memory[25] = 32'h00445303; // lhu   t1, 4(s0)

        // S-Type (Stores) 
        ins_memory[26] = 32'h00940223; // sb    s1, 4(s0)
        ins_memory[27] = 32'h00941223; // sh    s1, 4(s0)
        ins_memory[28] = 32'h00942223; // sw    s1, 4(s0)

        // B-Type (Conditional Branches, +8 bytes) 
        ins_memory[29] = 32'h00940463; // beq   s0, s1, 8
        ins_memory[30] = 32'h00941463; // bne   s0, s1, 8
        ins_memory[31] = 32'h00944463; // blt   s0, s1, 8
        ins_memory[32] = 32'h00945463; // bge   s0, s1, 8
        ins_memory[33] = 32'h00946463; // bltu  s0, s1, 8
        ins_memory[34] = 32'h00947463; // bgeu  s0, s1, 8

        // J-Type & I-Type (Unconditional Jumps) 
        ins_memory[35] = 32'h0080036F; // jal   t1, 8
        ins_memory[36] = 32'h00440367; // jalr  t1, 4(s0)

        // System & Memory Ordering 
        ins_memory[37] = 32'h0FF0000F; // fence iorw, iorw
        ins_memory[38] = 32'h00000073; // ecall
        ins_memory[39] = 32'h00100073; // ebreak
    end
endmodule