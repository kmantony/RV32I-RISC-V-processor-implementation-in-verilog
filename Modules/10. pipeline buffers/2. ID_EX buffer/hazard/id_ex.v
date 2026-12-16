module id_ex (
    input clk, rst, clr,                  //clr = FlushE
    input  RegWriteD, MemWriteD, JmupD, BranchD, ALUSrcD, 
    input [1:0] ResultSrcD, 
    input [2:0] ALUControlD,
    input [4:0] Rs1D, Rs2D, RdD,
    input [31:0] RD1, RD2, PCD, ImmExtD, PCPlus4D,
    output reg RegWriteE, MemWriteE, JmupE, BranchE, ALUSrcE,
    output reg [1:0] ResultSrcE,
    output reg [2:0] ALUControlE,
    output reg [4:0] Rs1E, Rs2E, RdE,
    output reg [31:0] RD1E, RD2E, PCE, ImmExtE, PCPlus4E
);
    always @ (posedge clk, posedge rst) begin

      if (rst || clr) begin
        RegWriteE <= 1'b0;
        MemWriteE <= 1'b0;
        JmupE <= 1'b0;
        BranchE <= 1'b0;
        ALUSrcE <= 1'b0;
        ResultSrcE <= 2'b00;
        ALUControlE <= 3'd0;
        Rs1E <= 5'b00000;
        Rs2E <= 5'b00000;
        RdE <= 5'b00000;
        RD1E <= 32'd0;
        RD2E <= 32'd0;
        PCE <= 32'd0;
        ImmExtE <= 32'd0;
        PCPlus4E <= 32'd0;
      end

      else begin
        RegWriteE <= RegWriteD;
        MemWriteE <= MemWriteD;
        JmupE <= JmupD;
        BranchE <= BranchD;
        ALUSrcE <= ALUSrcD;
        ResultSrcE <= ResultSrcD;
        ALUControlE <= ALUControlD;
        Rs1E <= Rs1D;
        Rs2E <= Rs2D;
        RdE <= RdD;
        RD1E <= RD1;
        RD2E <= RD2;
        PCE <= PCD;
        ImmExtE <= ImmExtD;
        PCPlus4E <= PCPlus4D;
      end
    end
endmodule