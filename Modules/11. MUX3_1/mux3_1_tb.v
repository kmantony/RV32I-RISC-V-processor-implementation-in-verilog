module mux3_1_tb ();

    reg [31:0] in1, in2, in3;
    reg [1:0] sel;
    wire [31:0] out;

    initial begin
        $dumpfile ("3_1mux_wave.vcd");
        $dumpvars (0, mux3_1_tb);

        $display("time | in1 | in2 | in3 | sel | out");
        $monitor("%t | %h | %h | %h | %b | %h", $time, in1, in2, in3, sel, out);

        in1 = 32'd4; in2 = 32'd8; in3 = 32'd12; sel = 00; #10;
        in1 = 32'd4; in2 = 32'd8; in3 = 32'd12; sel = 01; #10;
        in1 = 32'd4; in2 = 32'd8; in3 = 32'd12; sel = 10; #10;
        in1 = 32'd4; in2 = 32'd8; in3 = 32'd12; sel = 11; #10;

        $finish;
    end

    mux3_1 dut (in1, in2, in3, sel , out);

endmodule
