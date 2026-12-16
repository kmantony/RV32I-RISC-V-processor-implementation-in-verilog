module if_id (
    input clk, rst, en, clr,                   //EN = ~StallD, CLR = FlushD
    input [31:0] RD, PCF, PCPlus4,
    output reg [31:0] InstrD, PCD, PCPlus4D
);
    always @ (posedge clk, posedge rst) begin

      if (rst || clr) begin
        InstrD <= 32'd0;
        PCD <= 32'd0;
        PCPlus4D <= 32'd0;
      end

      else if (en)begin
        InstrD <= RD;
        PCD <= PCF;
        PCPlus4D <= PCPlus4;
      end
    end

endmodule