
module pipelined_processor (
    input clk,
    input rst,

    // Debug outputs
    output wire [31:0] PCF,
    output wire [31:0] InstrF,
    output wire [31:0] ResultW
);

    // =====================================================
    // IF STAGE
    // =====================================================

    wire [31:0] PCPlus4F;
    wire [31:0] PCNext;
    wire [31:0] InstrF_Flush;

    // Program counter
    program_counter PC (
        .clk(clk),
        .rst(rst),
        .pc_in(PCNext),
        .pc_out(PCF)
    );

    // Instruction memory
    instruction_memory IMEM (
        .rst(rst),
        .program_counter(PCF),
        .instruction_word(InstrF)
    );

    // PC + 4
    adder PC_ADDER (
        .in1(PCF),
        .in2(32'd4),
        .sum(PCPlus4F)
    );


    // =====================================================
    // IF / ID PIPELINE REGISTER
    // =====================================================

    wire [31:0] InstrD;
    wire [31:0] PCD;
    wire [31:0] PCPlus4D;

    wire PCSrcE;

    // Insert NOP after a taken branch
    assign InstrF_Flush =
        PCSrcE ? 32'h00000013 : InstrF;

    if_id IF_ID (
        .clk(clk),
        .rst(rst),
        .RD(InstrF_Flush),
        .PCF(PCF),
        .PCPlus4(PCPlus4F),
        .InstrD(InstrD),
        .PCD(PCD),
        .PCPlus4D(PCPlus4D)
    );


    // =====================================================
    // ID STAGE
    // =====================================================

    wire [31:0] RD1;
    wire [31:0] RD2;

    wire [31:0] ImmExtD;

    wire RegWriteD;
    wire MemWriteD;
    wire ALUSrcD;
    wire ResultSrcD_single;
    wire [1:0] ResultSrcD;
    wire [1:0] ImmSrcD;
    wire [2:0] ALUControlD;

    wire BranchD;

    wire [31:0] ResultW;

    // Register file
    register REG_FILE (
        .clk(clk),
        .rst(rst),
        .regwrite(RegWriteW),
        .rs1(InstrD[19:15]),
        .rs2(InstrD[24:20]),
        .rd(RdW),
        .wd(ResultW),
        .rd1(RD1),
        .rd2(RD2)
    );

    // Control unit
    wire PCSrcUnused;

    control_unit CONTROL (
        .zero(1'b0),
        .funct7(InstrD[31:25]),
        .funct3(InstrD[14:12]),
        .opcode(InstrD[6:0]),
        .pc_src(PCSrcUnused),
        .result_src(ResultSrcD_single),
        .memwrite(MemWriteD),
        .alu_src(ALUSrcD),
        .regwrite(RegWriteD),
        .imm_src(ImmSrcD),
        .alu_control(ALUControlD)
    );

    // Extend immediate
    immediate_extender IMM_EXT (
        .inst(InstrD[31:7]),
        .imm_src(ImmSrcD),
        .imm_ext(ImmExtD)
    );

    // Detect BEQ in decode stage
    assign BranchD =
        (InstrD[6:0] == 7'b1100011) &&
        (InstrD[14:12] == 3'b000);

    // Encode write-back selection:
    // 00 = ALU result
    // 01 = Memory data
    // 10 = PC + 4 (reserved for jump support)
    assign ResultSrcD = {1'b0, ResultSrcD_single};


    // =====================================================
    // ID / EX PIPELINE REGISTER
    // =====================================================

    wire RegWriteE;
    wire MemWriteE;
    wire JumpE;
    wire BranchE;
    wire ALUSrcE;

    wire [1:0] ResultSrcE;
    wire [2:0] ALUControlE;

    wire [4:0] RdE;

    wire [31:0] RD1E;
    wire [31:0] RD2E;
    wire [31:0] PCE;
    wire [31:0] ImmExtE;
    wire [31:0] PCPlus4E;

    // Flush the instruction in ID when a branch is taken
    wire RegWriteD_F;
    wire MemWriteD_F;
    wire BranchD_F;
    wire ALUSrcD_F;
    wire [1:0] ResultSrcD_F;
    wire [2:0] ALUControlD_F;

    assign RegWriteD_F = PCSrcE ? 1'b0 : RegWriteD;
    assign MemWriteD_F = PCSrcE ? 1'b0 : MemWriteD;
    assign BranchD_F   = PCSrcE ? 1'b0 : BranchD;
    assign ALUSrcD_F   = PCSrcE ? 1'b0 : ALUSrcD;
    assign ResultSrcD_F = PCSrcE ? 2'b00 : ResultSrcD;
    assign ALUControlD_F = PCSrcE ? 3'b000 : ALUControlD;

    id_ex ID_EX (
        .clk(clk),
        .rst(rst),

        .RegWriteD(RegWriteD_F),
        .MemWriteD(MemWriteD_F),
        .JmupD(1'b0),
        .BranchD(BranchD_F),
        .ALUSrcD(ALUSrcD_F),

        .ResultSrcD(ResultSrcD_F),
        .ALUControlD(ALUControlD_F),

        .RdD(InstrD[11:7]),

        .RD1(RD1),
        .RD2(RD2),
        .PCD(PCD),
        .ImmExtD(ImmExtD),
        .PCPlus4D(PCPlus4D),

        .RegWriteE(RegWriteE),
        .MemWriteE(MemWriteE),
        .JmupE(JumpE),
        .BranchE(BranchE),
        .ALUSrcE(ALUSrcE),

        .ResultSrcE(ResultSrcE),
        .ALUControlE(ALUControlE),

        .RdE(RdE),

        .RD1E(RD1E),
        .RD2E(RD2E),
        .PCE(PCE),
        .ImmExtE(ImmExtE),
        .PCPlus4E(PCPlus4E)
    );


    // =====================================================
    // EX STAGE
    // =====================================================

    wire [31:0] ALUSrcB;
    wire [31:0] ALUResultE;
    wire ZeroE;
    wire [31:0] PCTargetE;

    // ALU source selection
    // 0 = RD2E
    // 1 = Immediate
    mux ALU_SRC_MUX (
        .in1(ImmExtE),
        .in2(RD2E),
        .sel(ALUSrcE),
        .out(ALUSrcB)
    );

    // ALU
    alu ALU (
        .alu_control(ALUControlE),
        .src_A(RD1E),
        .src_B(ALUSrcB),
        .zero(ZeroE),
        .alu_result(ALUResultE)
    );

    // Branch target = PCE + immediate
    adder BRANCH_ADDER (
        .in1(PCE),
        .in2(ImmExtE),
        .sum(PCTargetE)
    );

    // Branch decision in EX stage
    assign PCSrcE = BranchE & ZeroE;


    // =====================================================
    // EX / MEM PIPELINE REGISTER
    // =====================================================

    wire RegWriteM;
    wire MemWriteM;
    wire [1:0] ResultSrcM;

    wire [4:0] RdM;

    wire [31:0] ALUResultM;
    wire [31:0] WriteDataM;
    wire [31:0] PCPlus4M;

    ex_mem EX_MEM (
        .clk(clk),
        .rst(rst),

        .RegWriteE(RegWriteE),
        .MemWriteE(MemWriteE),
        .ResultSrcE(ResultSrcE),

        .RdE(RdE),
        .ALUResultE(ALUResultE),
        .WriteDataE(RD2E),
        .PCPlus4E(PCPlus4E),

        .RegWriteM(RegWriteM),
        .MemWriteM(MemWriteM),
        .ResultSrcM(ResultSrcM),

        .RdM(RdM),
        .ALUResultM(ALUResultM),
        .WriteDataM(WriteDataM),
        .PCPlus4M(PCPlus4M)
    );


    // =====================================================
    // MEM STAGE
    // =====================================================

    wire [31:0] ReadDataM;

    data_memory DMEM (
        .clk(clk),
        .rst(rst),
        .memwrite(MemWriteM),
        .alu_result(ALUResultM),
        .write_data(WriteDataM),
        .RD(ReadDataM)
    );


    // =====================================================
    // MEM / WB PIPELINE REGISTER
    // =====================================================

    wire RegWriteW;
    wire [1:0] ResultSrcW;

    wire [4:0] RdW;

    wire [31:0] ALUResultW;
    wire [31:0] ReadDataW;
    wire [31:0] PCPlus4W;

    mem_wb MEM_WB (
        .clk(clk),
        .rst(rst),

        .RegWriteM(RegWriteM),
        .ResultSrcM(ResultSrcM),

        .RdM(RdM),
        .ALUResultM(ALUResultM),
        .ReadDataM(ReadDataM),
        .PCPlus4M(PCPlus4M),

        .RegWriteW(RegWriteW),
        .ResultSrcW(ResultSrcW),

        .RdW(RdW),
        .ALUResultW(ALUResultW),
        .ReadDataW(ReadDataW),
        .PCPlus4W(PCPlus4W)
    );


    // =====================================================
    // WB STAGE
    // =====================================================

    // 00 = ALU result
    // 01 = Memory read data
    // 10 = PC + 4

    mux3_1 RESULT_MUX (
        .in1(ALUResultW),
        .in2(ReadDataW),
        .in3(PCPlus4W),
        .sel(ResultSrcW),
        .out(ResultW)
    );


    // =====================================================
    // NEXT PC SELECTION
    // =====================================================

    // 0 = PC + 4
    // 1 = Branch target

    mux PC_MUX (
        .in1(PCTargetE),
        .in2(PCPlus4F),
        .sel(PCSrcE),
        .out(PCNext)
    );

endmodule
