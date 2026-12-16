module control_unit_tb ();
    reg zero;
    reg [6:0] funct7;
    reg [2:0] funct3;  
    reg [6:0] opcode;  
    wire pc_src , result_src, memwrite, alu_src, regwrite;
    wire [1:0] imm_src;
    wire [2:0] alu_control;

    initial begin

        $dumpfile ("control_unit_wave.vcd");
        $dumpvars (0, control_unit_tb);

        $display ("time | zero | funct7 | funct3 | opcode | pc_src | result_src | memwrite | alu_src | regwrite | immsrc | alu_control");
        $monitor ("%t | %b | %h | %h | %h | %b | %b | %b | %b | %b | %h | %h", $time, zero, funct7, funct3, opcode, pc_src , result_src, memwrite, alu_src, regwrite, imm_src, alu_control);
        
        zero = 1'b0; funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b0000000; #10;  //initial
        zero = 1'b0; funct7 = 7'b0000000; funct3 = 3'b010; opcode = 7'b0000011; #10;  //lw
        zero = 1'b0; funct7 = 7'b0000000; funct3 = 3'b010; opcode = 7'b0100011; #10;  //sw
        zero = 1'b0; funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b0110011; #10;  //add
        zero = 1'b0; funct7 = 7'b0100000; funct3 = 3'b000; opcode = 7'b0110011; #10;  //sub
        zero = 1'b0; funct7 = 7'b0000000; funct3 = 3'b010; opcode = 7'b0110011; #10;  //slt
        zero = 1'b0; funct7 = 7'b0000000; funct3 = 3'b110; opcode = 7'b0110011; #10;  //or
        zero = 1'b0; funct7 = 7'b0000000; funct3 = 3'b111; opcode = 7'b0110011; #10;  //and
        zero = 1'b0; funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b1100011; #10;  //beq not taken
        zero = 1'b1; funct7 = 7'b0000000; funct3 = 3'b000; opcode = 7'b1100011; #10;  //beq taken

        $finish;
    end

    control_unit dut (zero, funct7, funct3, opcode, pc_src, result_src, memwrite, alu_src, regwrite, imm_src, alu_control);
endmodule