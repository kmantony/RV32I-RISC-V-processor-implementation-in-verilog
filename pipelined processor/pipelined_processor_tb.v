module single_cycle_processor_tb ();
    reg clk, rst;
    wire [31:0] PCF, InstrF, ResultW;
    
    initial clk = 0;

    always begin
        #5; clk = ~clk;
    end

    initial begin
        $dumpfile ("pipelines_processor.vcd");
        $dumpvars (0, single_cycle_processor_tb);

        $display ("time | rst | PCF | InstrF | ResultW");
        $monitor ("%t | %b | %h | %h | %h", $time, rst, PCF, InstrF, ResultW);

        rst = 1; #10;
        rst = 0; #100;

        $finish;

    end

    pipelined_processor dut (clk, rst, PCF, InstrF, ResultW);

endmodule