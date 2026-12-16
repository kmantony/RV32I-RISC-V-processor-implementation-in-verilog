module control_unit(
    input [6:0] funct7,  //funct7 => InstrD[31:25]
    input [2:0] funct3,  //funct3 => InstrD[14:12]
    input [6:0] opcode,  //opcode => InstrD[6:0]
    output reg [1:0] result_src,
    output reg memwrite, alu_src, regwrite, branch, jump,
    output reg [1:0] imm_src,
    output reg [2:0] alu_control
);

    always @ (*) begin
      //initial values
      result_src  = 2'b00;
      memwrite    = 1'b0;
      alu_src     = 1'b0;
      regwrite    = 1'b0;
      branch      = 1'b0;
      jump        = 1'b0;
      imm_src     = 2'b00;
      alu_control = 3'b000;

      case (opcode)
        //lw
        7'b0000011: begin     
            if (funct3 == 3'b010) begin
                result_src  = 2'b01;
                memwrite    = 1'b0;
                alu_src     = 1'b1;
                regwrite    = 1'b1;
                branch      = 1'b0;
                jump        = 1'b0;
                imm_src     = 2'b00;
                alu_control = 3'b000;
            end
        end
        //sw
        7'b0100011: begin
            if (funct3 == 3'b010) begin
                result_src  = 2'b00;
                memwrite    = 1'b1;
                alu_src     = 1'b1;
                regwrite    = 1'b0;
                branch      = 1'b0;
                jump        = 1'b0;
                imm_src     = 2'b01;
                alu_control = 3'b000;
            end
        end
        //R-type
        7'b0110011: begin
            if (funct3 == 3'b000) begin
                //add
                if (funct7 == 7'b0000000) begin   
                    result_src  = 2'b00;
                    memwrite    = 1'b0;
                    alu_src     = 1'b0;
                    regwrite    = 1'b1;
                    branch      = 1'b0;
                    jump        = 1'b0;
                    imm_src     = 2'b00;
                    alu_control = 3'b000;
                end
                //sub
                else if (funct7 == 7'b0100000) begin
                    result_src  = 2'b00;
                    memwrite    = 1'b0;
                    alu_src     = 1'b0;
                    regwrite    = 1'b1;
                    branch      = 1'b0;
                    jump        = 1'b0;
                    imm_src     = 2'b00;
                    alu_control = 3'b001;
                end
            end
            //slt
            else if ((funct3 == 3'b010) && (funct7 == 7'b0000000)) begin
                result_src  = 2'b00;
                memwrite    = 1'b0;
                alu_src     = 1'b0;
                regwrite    = 1'b1;
                branch      = 1'b0;
                jump        = 1'b0;
                imm_src     = 2'b00;
                alu_control = 3'b101;
            end
            //or
            else if ((funct3 == 3'b110) && (funct7 == 7'b0000000)) begin
                result_src  = 2'b00;
                memwrite    = 1'b0;
                alu_src     = 1'b0;
                regwrite    = 1'b1;
                branch      = 1'b0;
                jump        = 1'b0;
                imm_src     = 2'b00;
                alu_control = 3'b011;
            end
            //and
            else if ((funct3 == 3'b111) && (funct7 == 7'b0000000)) begin
                result_src  = 2'b00;
                memwrite    = 1'b0;
                alu_src     = 1'b0;
                regwrite    = 1'b1;
                branch      = 1'b0;
                jump        = 1'b0;
                imm_src     = 2'b00;
                alu_control = 3'b010;
            end
        end
        //addi
        7'b0010011: begin
            if (funct3 == 3'b000) begin
                result_src  = 2'b00;
                memwrite    = 1'b0;
                alu_src     = 1'b1;
                regwrite    = 1'b1;
                branch      = 1'b0;
                jump        = 1'b0;
                imm_src     = 2'b00;
                alu_control = 3'b000;
            end
        end
        //beq
        7'b1100011: begin
            if (funct3 == 3'b000) begin
                result_src  = 2'b00;
                memwrite    = 1'b0;
                alu_src     = 1'b0;
                regwrite    = 1'b0;
                branch      = 1'b1;
                jump        = 1'b0;
                imm_src     = 2'b10;
                alu_control = 3'b001;
            end
        end
        //jal
        7'b1101111: begin
            result_src  = 2'b10;
            memwrite    = 1'b0;
            alu_src     = 1'b0;
            regwrite    = 1'b1;
            branch      = 1'b0;
            jump        = 1'b1;
            imm_src     = 2'b11;
            alu_control = 3'b000;
        end
        default: begin 
            result_src  = 2'b00;
            memwrite    = 1'b0;
            alu_src     = 1'b0;
            regwrite    = 1'b0;
            branch      = 1'b0;
            jump        = 1'b0;
            imm_src     = 2'b00;
            alu_control = 3'b000;
        end
      endcase
    end

endmodule
