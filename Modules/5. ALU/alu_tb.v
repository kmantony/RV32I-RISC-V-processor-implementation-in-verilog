module alu_tb ();

    reg [2:0] alu_control;
    reg [31:0] src_A, src_B;
    wire zero;
    wire [31:0] alu_result;

    initial begin

        $dumpfile ("alu_wave.vcd");
        $dumpvars (0, alu_tb);

        $display ("time | alu_control | src_A | src_B | zero | alu_result");
        $monitor ("%t | %h | %h | %h | %b | %h",$time , alu_control, src_A, src_B, zero, alu_result);

        alu_control = 3'b000; src_A = 32'd4; src_B = 32'd2; #10; //ADD
        alu_control = 3'b001; src_A = 32'd9; src_B = 32'd3; #10; //SUB
        alu_control = 3'b010; src_A = 32'd3; src_B = 32'd2; #10; //AND
        alu_control = 3'b011; src_A = 32'd3; src_B = 32'd2; #10; //OR
        alu_control = 3'b101; src_A = -32'd4; src_B = 32'd4; #10; // SLT;

        $finish;

    end

    alu dut (alu_control, src_A, src_B, zero, alu_result);

endmodule 