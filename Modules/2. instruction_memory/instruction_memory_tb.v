module instruction_memory_tb ( );
    reg rst;
    reg [31:0] program_counter;
    wire [31:0] instruction_word;

    instruction_memory dut (rst, program_counter, instruction_word);

    initial begin 
        $dumpfile ("instruction_memory_wave.vcd");
        $dumpvars (0, instruction_memory_tb);
        $display("time | rst |  program_counter  |  instruction_word");
        $monitor("%t | %b | %h | %h", $time, rst, program_counter, instruction_word);
        rst = 1'b0; #10;
        rst = 1'b1; #10;
        program_counter = 32'd0; #10;
        program_counter = 32'd4; #10;
        program_counter = 32'd20; #10;
        program_counter = 32'd156; #10;
        program_counter = 32'd160; #10; //NOP
        $finish;
    end

endmodule