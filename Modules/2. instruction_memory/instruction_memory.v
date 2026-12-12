module instruction_memory (
    input [31:0] program_counter,
    output wire [31:0] instruction_word
);
    reg [31:0] ins_memory [0:7];

    assign instruction_word = (program_counter[31:2] < 30'd8) ? ins_memory[program_counter[31:2]] : 32'h00000013; 
    //when pc>157 => No Operation since program_counter[156] corresponds to ins_memory[40] and 
    //if pc[31:0] is given it will increament like 0,4,8,.. rather than 0,1,2.. as pc is increamented by 4

    //predefined instructions
    initial begin

        // R-Type (Register-Register ALU) 
        ins_memory[0] = 32'h00940333; // ADD  t1, s0, s1
        ins_memory[1] = 32'h40940333; // SUB  t1, s0, s1
        ins_memory[2] = 32'h00942333; // SLT  t1, s0, s1
        ins_memory[3] = 32'h00946333; // OR   t1, s0, s1
        ins_memory[4] = 32'h00947333; // AND  t1, s0, s1

        // B-Type (Conditional Branches, +8 bytes) 
        ins_memory[5] = 32'h00940463; // BEQ  s0, s1, 8

        // S-Type (Stores) 
        ins_memory[6] = 32'h00942223; // SW   s1, 4(s0)

        // I-Type instruction
        ins_memory[7] = 32'h00442303; // LW   t1, 4(s0)

    end
endmodule