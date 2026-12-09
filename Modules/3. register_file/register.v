module register (
    input clk, rst, regwrite,
    input [4:0] rs1, rs2, rd,    //rs1 => instruction_word[19:15], rs2 => instruction_word[24:20], rd => instruction_word[11:7]
    input [31:0] wd,
    output wire [31:0] rd1, rd2
);
  
    reg [31:0] reg_memory [0:31];
    integer i;

    assign rd1 = (rst ||(rs1==0)) ? {32{1'b0}} : reg_memory [rs1];
    assign rd2 = (rst || (rs2==0)) ? {32{1'b0}} : reg_memory [rs2];

    always @ (posedge clk, posedge rst) begin
      if (rst) begin
        for (i=0; i<32; i=i+1) 
            reg_memory[i] <= {32{1'b0}};
      end
      else begin
            reg_memory[rd] <= (regwrite && (rd!=0))? wd : reg_memory[rd];
      end
    end
endmodule