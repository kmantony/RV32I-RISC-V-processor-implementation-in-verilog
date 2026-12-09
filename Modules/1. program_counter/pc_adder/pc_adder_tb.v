module pc_adder_tb ();
    reg [31:0] current_pc;
    wire [31:0] next_pc;
    initial begin
        $dumpfile("pc_adder_wave.vcd");
        $dumpvars(0, pc_adder_tb);

        $display("Time |  current_pc  | next_pc");
        $monitor("%t | %h  | %h", $time, current_pc, next_pc);

        current_pc = 32'd4;  #10; 
        current_pc = 4'd8;  #10;

        $finish;
    end

    pc_adder dut (current_pc, next_pc);

endmodule