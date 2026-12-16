module control_unit_tb ();
    reg [6:0] funct7;
    reg [2:0] funct3;  
    reg [6:0] opcode;  
    wire [1:0] result_src;
    wire memwrite, alu_src, regwrite, branch, jump;
    wire [1:0] imm_src;
    wire [2:0] alu_control;

    initial begin

        $dumpfile ("control_unit_wave.vcd");
        $dumpvars (0, control_unit_tb);

        $display ("time | funct7  | funct3 | opcode  | result_src | memwrite | alu_src | regwrite | branch | jump | immsrc | alu_control");
        $monitor ("%4t | %b |  %b   | %b |     %b     |    %b     |    %b    |    %b     |   %b    |  %b   |   %b   |     %b", 
                  $time, funct7, funct3, opcode, result_src, memwrite, alu_src, regwrite, branch, jump, imm_src, alu_control);
        
        funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b0000000; #10;  // initial / default
        funct7 = 7'b0000000; funct3 = 3'b010; opcode = 7'b0000011; #10;  // lw
        funct7 = 7'b0000000; funct3 = 3'b010; opcode = 7'b0100011; #10;  // sw
        funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b0110011; #10;  // add
        funct7 = 7'b0100000; funct3 = 3'b000; opcode = 7'b0110011; #10;  // sub
        funct7 = 7'b0000000; funct3 = 3'b010; opcode = 7'b0110011; #10;  // slt
        funct7 = 7'b0000000; funct3 = 3'b110; opcode = 7'b0110011; #10;  // or
        funct7 = 7'b0000000; funct3 = 3'b111; opcode = 7'b0110011; #10;  // and
        funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b0010011; #10;  // addi
        funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b1100011; #10;  // beq
        funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b1101111; #10;  // jal

        $finish;
    end

    control_unit dut (funct7, funct3, opcode, result_src, memwrite, alu_src, regwrite, branch, jump, imm_src, alu_control);
endmodule
