module alu (
    input [2:0] alu_control,
    input [31:0] src_A, src_B,
    output wire zero,
    output reg [31:0] alu_result
);
    always @ (*) begin
      case (alu_control) 
        3'b000: alu_result = src_A + src_B;   //ADD
        3'b001: alu_result = src_A - src_B;   //SUB
        3'b010: alu_result = src_A & src_B;   //AND
        3'b011: alu_result = src_A | src_B;   //OR
        3'b101: alu_result = ($signed(src_A) < $signed(src_B))? 1'b1 : 1'b0;  //SET LESS THAN (SLT) uses signed 2'complement 
        default: alu_result = {32{1'b0}};
      endcase
    end

    assign zero = (alu_result == 0)? 1'b1 : 1'b0;

endmodule