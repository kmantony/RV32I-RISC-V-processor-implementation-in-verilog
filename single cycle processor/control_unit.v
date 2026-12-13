module control_unit(
    input zero,
    input [6:0] funct7,  //funct7 => instruction_word[31:25]
    input [2:0] funct3,  //funct3 => instruction_word[14:12]
    input [6:0] opcode,  //opcode => instruction_word[6:0]
    output reg pc_src , result_src, memwrite, alu_src, regwrite,
    output reg [1:0] imm_src,
    output reg [2:0] alu_control
);

    always @ (*) begin
      //initial values
      pc_src = 1'b0;
      result_src = 1'b0;
      memwrite = 1'b0;
      alu_src = 1'b0;
      regwrite = 1'b0;
      imm_src = 2'b00;
      alu_control = 3'b000;
      case (opcode)
        //lw
        7'b0000011: begin     
            if (funct3 == 3'b010) begin
                pc_src = 1'b0;
                result_src = 1'b1;
                memwrite = 1'b0;
                alu_src = 1'b1;
                regwrite = 1'b1;
                imm_src = 2'b00;
                alu_control = 3'b000;
            end
        end
        //sw
        7'b0100011: begin
            if (funct3 == 3'b010) begin
                pc_src = 1'b0;
                result_src = 1'b0;
                memwrite = 1'b1;
                alu_src = 1'b1;
                regwrite = 1'b0;
                imm_src = 2'b01;
                alu_control = 3'b000;
            end
        end
        7'b0110011: begin
            if (funct3 == 3'b000) begin
                //add
                if (funct7 == 7'b0000000) begin   
                        pc_src = 1'b0;
                        result_src = 1'b0;
                        memwrite = 1'b0;
                        alu_src = 1'b0;
                        regwrite = 1'b1;
                        imm_src = 2'b00;
                        alu_control = 3'b000;
                end
                //sub
                else if (funct7 == 7'b0100000) begin
                        pc_src = 1'b0;
                        result_src = 1'b0;
                        memwrite = 1'b0;
                        alu_src = 1'b0;
                        regwrite = 1'b1;
                        imm_src = 2'b00;
                        alu_control = 3'b001;
                end
            end
            //slt
            else if ((funct3 == 3'b010) && (funct7 == 7'b0000000)) begin
                pc_src = 1'b0;
                result_src = 1'b0;
                memwrite = 1'b0;
                alu_src = 1'b0;
                regwrite = 1'b1;
                imm_src = 2'b00;
                alu_control = 3'b101;
            end
            //or
            else if ((funct3 == 3'b110) && (funct7 == 7'b0000000)) begin
                pc_src = 1'b0;
                result_src = 1'b0;
                memwrite = 1'b0;
                alu_src = 1'b0;
                regwrite = 1'b1;
                imm_src = 2'b00;
                alu_control = 3'b011;
            end
            //and
            else if ((funct3 == 3'b111) && (funct7 == 7'b0000000)) begin
                pc_src = 1'b0;
                result_src = 1'b0;
                memwrite = 1'b0;
                alu_src = 1'b0;
                regwrite = 1'b1;
                imm_src = 2'b00;
                alu_control = 3'b010;
            end
        end
        //beq
        7'b1100011: begin
            if (funct3 == 3'b000) begin
                pc_src = zero;    //zero=1 => taken and zero=0 => not taken
                result_src = 1'b0;
                memwrite = 1'b0;
                alu_src = 1'b0;
                regwrite = 1'b0;
                imm_src = 2'b10;
                alu_control = 3'b001;
            end
        end
        default: begin 
            pc_src = 1'b0;
            result_src = 1'b0;
            memwrite = 1'b0;
            alu_src = 1'b0;
            regwrite = 1'b0;
            imm_src = 2'b00;
            alu_control = 3'b000;
        end
      endcase
    end

endmodule