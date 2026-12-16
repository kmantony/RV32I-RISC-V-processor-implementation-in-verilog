module program_counter_tb ();
    reg clk, rst, en;  
    reg [31:0] pc_in;
    wire [31:0] pc_out;

    initial clk = 0;

    always begin 
        #5; clk = ~clk; 
    end

    initial begin
        $dumpfile ("program_counter_wave.vcd");
        $dumpvars (0, program_counter_tb);

        $display ("time | rst | en | pc_in | pc_out");
        $monitor ("%t | %b | %b | %h | %h", $time, rst, en, pc_in, pc_out);

        rst = 1; en = 0; pc_in = 32'd0; #10;
        rst = 0; en = 0; pc_in = 32'd4; #10;
        rst = 0; en = 1; pc_in = 32'd8; #10;
        rst = 0; en = 1; pc_in = 32'd12; #10;
        rst = 0; en = 0; pc_in = 32'd16; #10;

        $finish;
    end

    program_counter dut (clk, rst, en, pc_in, pc_out);

endmodule