module adder_tb ();
    reg [31:0] in1, in2;
    wire [31:0] sum;
    initial begin
        $dumpfile("adder_wave.vcd");
        $dumpvars(0, adder_tb);

        $display("Time |  in1  | in2 | sum");
        $monitor("%t | %h  | %h | %h", $time, in1, in2, sum);

        in1 = 32'd4; in2 = 32'd8;  #10; 
        in1 = 32'd16; in2 = 32'd20;  #10;

        $finish;
    end

    adder dut (in1, in2, sum);

endmodule