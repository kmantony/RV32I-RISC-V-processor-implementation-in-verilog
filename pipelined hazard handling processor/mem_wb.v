module mem_wb(
    input clk, rst,
    input  RegWriteM,  
    input [1:0] ResultSrcM, 
    input [4:0] RdM,
    input [31:0] ALUResultM, ReadDataM, PCPlus4M,
    output reg  RegWriteW,  
    output reg [1:0] ResultSrcW, 
    output reg [4:0] RdW,
    output reg [31:0] ALUResultW, ReadDataW, PCPlus4W
);
    always @ (posedge clk, posedge rst) begin

      if (rst) begin
        RegWriteW <= 1'b0;
        ResultSrcW <= 2'b00;
        RdW <= 5'b00000;
        ALUResultW <= 32'd0;
        ReadDataW <= 32'd0;
        PCPlus4W <= 32'd0;
      end

      else begin
        RegWriteW <= RegWriteM;
        ResultSrcW <= ResultSrcM;
        RdW <= RdM;
        ALUResultW <= ALUResultM;
        ReadDataW <= ReadDataM;
        PCPlus4W <= PCPlus4M;
      end
    end
endmodule