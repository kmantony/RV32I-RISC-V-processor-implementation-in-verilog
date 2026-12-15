`include "adder.v"
`include "alu.v"
`include "control_unit.v"
`include "data_memory.v"
`include "immediate_extender.v"
`include "instruction_memory.v"
`include "mux.v"
`include "program_counter.v"
`include "register.v"
`include "mux3_1.v"
`include "ex_mem.v"
`include "id_ex.v"
`include "if_id.v"
`include "mem_wb.v"

module pipelined_processor (
    input clk,
    input rst,
    output wire [31:0] PCF, InstrF, ResultW
);
    // INSTRUCTION FETCH STAGE
    wire [31:0] PCPlus4F, PCNext, InstrD, PCD, PCPlus4D, PCTargetE;
    wire PCSrcE;
    program_counter PC (.clk(clk), .rst(rst), .pc_in(PCNext), .pc_out(PCF));
    instruction_memory IMEM (.program_counter(PCF),.instruction_word(InstrF) );
    adder PC_ADDER (.in1(PCF), .in2(32'd4),.sum(PCPlus4F) );

    // IF/ID Pipeline Register
    if_id IF_ID (.clk(clk), .rst(rst),.RD(InstrF), .PCF(PCF), .PCPlus4(PCPlus4F),.InstrD(InstrD), .PCD(PCD), .PCPlus4D(PCPlus4D));

    // INSTRUCTION DECODE STAGE
    wire [31:0] RD1, RD2, ImmExtD;
    wire RegWriteD, MemWriteD, ALUSrcD, BranchD, JumpD, RegWriteW;
    wire [2:0] ALUControlD;
    wire [1:0] ResultSrcD, ImmSrcD;
    wire [4:0] RdW;


    register REG_FILE (.clk(clk), .rst(rst), .regwrite(RegWriteW), .rs1(InstrD[19:15]), .rs2(InstrD[24:20]), 
    .rd(RdW), .wd(ResultW),.rd1(RD1), .rd2(RD2));

    control_unit CONTROL (.funct7(InstrD[31:25]), .funct3(InstrD[14:12]), .opcode(InstrD[6:0]), .result_src(ResultSrcD),.memwrite(MemWriteD), 
    .alu_src(ALUSrcD), .regwrite(RegWriteD), .branch(BranchD), .jump(JumpD), .imm_src(ImmSrcD), .alu_control(ALUControlD));

    immediate_extender IMM_EXT (.inst(InstrD[31:7]), .imm_src(ImmSrcD), .imm_ext(ImmExtD));

    // ID/EX PIPELINE REGISTER
    wire RegWriteE, MemWriteE, ALUSrcE, BranchE, JumpE;
    wire [1:0] ResultSrcE;
    wire [2:0] ALUControlE;
    wire [4:0] RdE;
    wire [31:0] RD1E, RD2E, PCE, ImmExtE, PCPlus4E;

    id_ex ID_EX (.clk(clk), .rst(rst), .RegWriteD(RegWriteD), .MemWriteD(MemWriteD), .JmupD(JumpD), .BranchD(BranchD),.ALUSrcD(ALUSrcD),
    .ResultSrcD(ResultSrcD), .ALUControlD(ALUControlD), .RdD(InstrD[11:7]), .RD1(RD1), .RD2(RD2), .PCD(PCD), .ImmExtD(ImmExtD),
    .PCPlus4D(PCPlus4D), .RegWriteE(RegWriteE), .MemWriteE(MemWriteE), .JmupE(JumpE), .BranchE(BranchE), .ALUSrcE(ALUSrcE),
    .ResultSrcE(ResultSrcE), .ALUControlE(ALUControlE), .RdE(RdE), .RD1E(RD1E), .RD2E(RD2E), .PCE(PCE), .ImmExtE(ImmExtE),
    .PCPlus4E(PCPlus4E));

    // EXECUTE STAGE
    wire [31:0] ALUSrcB, ALUResultE;
    wire ZeroE;
    mux ALU_SRC_MUX (.in1(ImmExtE), .in2(RD2E), .sel(ALUSrcE), .out(ALUSrcB));
    alu ALU (.alu_control(ALUControlE), .src_A(RD1E), .src_B(ALUSrcB), .zero(ZeroE), .alu_result(ALUResultE));

    adder BRANCH_ADDER (.in1(PCE), .in2(ImmExtE), .sum(PCTargetE));

    assign PCSrcE = (BranchE & ZeroE) | JumpE;

    // EX/MEM PIPELINE REGISTER
    wire RegWriteM, MemWriteM;
    wire [1:0] ResultSrcM;
    wire [4:0] RdM;
    wire [31:0] ALUResultM, WriteDataM, PCPlus4M;
    ex_mem EX_MEM (.clk(clk), .rst(rst), .RegWriteE(RegWriteE), .MemWriteE(MemWriteE), .ResultSrcE(ResultSrcE), .RdE(RdE),
    .ALUResultE(ALUResultE), .WriteDataE(RD2E), .PCPlus4E(PCPlus4E), .RegWriteM(RegWriteM), .MemWriteM(MemWriteM), .ResultSrcM(ResultSrcM),
    .RdM(RdM), .ALUResultM(ALUResultM), .WriteDataM(WriteDataM), .PCPlus4M(PCPlus4M));

    // MEMORY ACCESS STAGE
    wire [31:0] ReadDataM;
    data_memory DMEM (.clk(clk), .rst(rst), .memwrite(MemWriteM), .alu_result(ALUResultM), .write_data(WriteDataM), .RD(ReadDataM));

    // MEM/WB PIPELINE REGISTER
    wire [1:0] ResultSrcW;
    wire [31:0] ALUResultW, ReadDataW, PCPlus4W;
    mem_wb MEM_WB (.clk(clk), .rst(rst), .RegWriteM(RegWriteM), .ResultSrcM(ResultSrcM), .RdM(RdM), .ALUResultM(ALUResultM), .ReadDataM(ReadDataM),
    .PCPlus4M(PCPlus4M), .RegWriteW(RegWriteW), .ResultSrcW(ResultSrcW), .RdW(RdW), .ALUResultW(ALUResultW), .ReadDataW(ReadDataW),
    .PCPlus4W(PCPlus4W));

    // WRITE BACK STAGE
    mux3_1 RESULT_MUX (.in1(ALUResultW), .in2(ReadDataW), .in3(PCPlus4W), .sel(ResultSrcW), .out(ResultW));

    mux PC_MUX (.in1(PCTargetE), .in2(PCPlus4F), .sel(PCSrcE), .out(PCNext));
endmodule

