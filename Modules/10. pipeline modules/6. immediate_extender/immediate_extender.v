module immediate_extender (
    input [24:0] inst,          // InstrD[31:7]
    input [1:0] imm_src,
    output reg [31:0] imm_ext
);
    always @ (*) begin
      case (imm_src) 
        2'b00: imm_ext = {{21{inst[24]}}, inst[23:13]};                           // I-type
        2'b01: imm_ext = {{21{inst[24]}}, inst[23:18], inst[4:0]};                // S-type
        2'b10: imm_ext = {{20{inst[24]}}, inst[0], inst[23:18], inst[4:1], 1'b0}; // B-type
        2'b11: imm_ext = {{12{inst[24]}}, inst[12:5], inst[13], inst[23:14], 1'b0}; // J-type (jal)
        default: imm_ext = 32'd0;
      endcase
    end
endmodule
