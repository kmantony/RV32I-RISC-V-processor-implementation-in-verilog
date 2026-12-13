module single_cycle_processor_tb ();
    reg clk, rst;
    wire [31:0] pc, instruction_word, writeback_result;
    
    initial clk = 0;

    always begin
        #5; clk = ~clk;
    end

    initial begin
        $dumpfile ("single_cycle_processor.vcd");
        $dumpvars (0, single_cycle_processor_tb);

        $display ("time | rst | pc | instruction_word | writeback_result");
        $monitor ("%t | %b | %h | %h | %h", $time, rst, pc, instruction_word, writeback_result);

        rst = 1; #10;
        rst = 0; #100;

        $finish;

    end

    single_cycle_processor dut (clk, rst, pc, instruction_word, writeback_result);

endmodule