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
        // loading test values for s0 and s1 to check writeback_result in testbench
        //reg_memory[8] <= 32'd10; // s0 = 10 (0x0000000a)
        //reg_memory[9] <= 32'd5;  // s1 = 5  (0x00000005)
      end
      else if (regwrite && (rd!=0)) begin
            reg_memory[rd] <= wd;
      end
    end
endmodule