`include "adder.v"
`include "alu.v"
`include "control_unit.v"
`include "data_memory.v"
`include "immediate_extender.v"
`include "instruction_memory.v"
`include "mux.v"
`include "program_counter.v"
`include "register.v"


module single_cycle_processor (
    input clk, rst,
    output wire [31:0] pc,
    output wire [31:0] instruction_word,
    output wire [31:0] writeback_result
);
    wire [31:0] pc_plus4, pc_target, pc_next;
    wire [31:0] rd1, rd2;
    wire [31:0] imm_ext, alu_src_b, alu_result;
    wire [31:0] read_data;
    wire zero, pc_src, result_src, memwrite, alu_src, regwrite;
    wire [1:0] imm_src;
    wire [2:0] alu_control;

    program_counter PC (
        .clk(clk),
        .rst(rst),
        .pc_in(pc_next),
        .pc_out(pc)
    );

    instruction_memory IMEM (
        .program_counter(pc),
        .instruction_word(instruction_word)
    );

    adder PC_ADDER (
        .in1(pc),
        .in2(32'd4),
        .sum(pc_plus4)
    );

    register REG_FILE (
        .clk(clk),
        .rst(rst),
        .regwrite(regwrite),
        .rs1(instruction_word[19:15]),
        .rs2(instruction_word[24:20]),
        .rd(instruction_word[11:7]),
        .wd(writeback_result),
        .rd1(rd1),
        .rd2(rd2)
    );

    control_unit CONTROL (
        .zero(zero),
        .funct7(instruction_word[31:25]),
        .funct3(instruction_word[14:12]),
        .opcode(instruction_word[6:0]),
        .pc_src(pc_src),
        .result_src(result_src),
        .memwrite(memwrite),
        .alu_src(alu_src),
        .regwrite(regwrite),
        .imm_src(imm_src),
        .alu_control(alu_control)
    );

    immediate_extender IMM_EXT (
        .inst(instruction_word[31:7]),
        .imm_src(imm_src),
        .imm_ext(imm_ext)
    );

    mux ALU_SRC_MUX (
        .in1(imm_ext),
        .in2(rd2),
        .sel(alu_src),
        .out(alu_src_b)
    );

    alu ALU (
        .alu_control(alu_control),
        .src_A(rd1),
        .src_B(alu_src_b),

        .zero(zero),
        .alu_result(alu_result)
    );

    data_memory DMEM (
        .clk(clk),
        .rst(rst),
        .memwrite(memwrite),

        .alu_result(alu_result),
        .write_data(rd2),

        .RD(read_data)
    );

    mux RESULT_MUX (
        .in1(read_data),
        .in2(alu_result),
        .sel(result_src),
        .out(writeback_result)
    );

    adder BRANCH_ADDER (
        .in1(pc),
        .in2(imm_ext),
        .sum(pc_target)
    );

    mux PC_MUX (
        .in1(pc_target),
        .in2(pc_plus4),
        .sel(pc_src),
        .out(pc_next)
    );

endmodule