module ex_mem (
    input clk, rst,
    input  RegWriteE, MemWriteE, 
    input [1:0] ResultSrcE,
    input [4:0] RdE, 
    input [31:0] ALUResultE, WriteDataE, PCPlus4E,
    output reg  RegWriteM, MemWriteM, 
    output reg [1:0] ResultSrcM, 
    output reg [4:0] RdM,
    output reg [31:0] ALUResultM, WriteDataM, PCPlus4M
);
    always @ (posedge clk, posedge rst) begin

      if (rst) begin
        RegWriteM <= 1'b0;
        MemWriteM <= 1'b0;
        ResultSrcM <= 2'b00;
        RdM <= 5'b00000;
        ALUResultM <= 32'd0;
        WriteDataM <= 32'd0;
        PCPlus4M <= 32'd0;
      end

      else begin
        RegWriteM <= RegWriteE;
        MemWriteM <= MemWriteE;
        ResultSrcM <= ResultSrcE;
        RdM <= RdE;
        ALUResultM <= ALUResultE;
        WriteDataM <= WriteDataE;
        PCPlus4M <= PCPlus4E;
      end
    end
endmodule