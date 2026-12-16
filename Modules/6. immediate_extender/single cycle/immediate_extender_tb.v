module immediate_extender_tb ();

    reg [24:0] inst;
    reg [1:0] imm_src;
    wire [31:0] imm_ext;

    initial begin

        $dumpfile ("immediate_extender_wave.vcd");
        $dumpvars (0, immediate_extender_tb);

        $display ("time | instruction | imm_src | imm_ext");
        $monitor ("%t | %h | %h | %h", $time, inst, imm_src, imm_ext);

        //I-type
        inst = 25'h0A00093; imm_src = 2'd0; #10;   
        inst = 25'h1600093; imm_src = 2'd0; #10;      

        //S-type
        inst = 25'h0112623; imm_src = 2'd1; #10;   
        inst = 25'h0112E23; imm_src = 2'd1; #10; 

         //B-type
        inst = 25'h0208463; imm_src = 2'd2; #10;   
        inst = 25'h0208CE3; imm_src = 2'd2; #10; 

        $finish;
    end

    immediate_extender dut (inst, imm_src, imm_ext);

endmodule