module pipelined_processor_hazardhandling_tb ();
    reg clk, rst;
    wire [31:0] PCF, InstrF, ResultW;
    
    initial clk = 0;

    always begin
        #5; clk = ~clk;
    end

    initial begin
        $dumpfile ("pipelined_processor_hazardhandling_wave.vcd");
        $dumpvars (0, pipelined_processor_hazardhandling_tb);

        $display ("time | rst | PCF | InstrF | ResultW");
        $monitor ("%t | %b | %h | %h | %h", $time, rst, PCF, InstrF, ResultW);

        rst = 1; #10;
        rst = 0; #100;

        $finish;

    end

    pipelined_hazardhandling_processor dut (clk, rst, PCF, InstrF, ResultW);

endmodule