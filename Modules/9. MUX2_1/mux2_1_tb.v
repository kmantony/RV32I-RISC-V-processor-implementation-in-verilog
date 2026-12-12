module mux2_1_tb ();

    reg [31:0] in1, in2;
    reg sel;
    wire [31:0] out;

    initial begin
        $dumpfile ("2_1mux_wave.vcd");
        $dumpvars (0, mux2_1_tb);

        $display("time | in1 | in2 | sel | out");
        $monitor("%t | %h | %h | %b | %h", $time, in1, in2, sel, out);

        in1 = 32'd4; in2 = 32'd8; sel = 0; #10;
        in1 = 32'd12; in2 = 32'd16; sel = 0; #10;

        in1 = 32'd4; in2 = 32'd8; sel = 1; #10;
        in1 = 32'd12; in2 = 32'd16; sel = 1; #10;

        $finish;
    end

    mux2_1 dut (in1, in2, sel , out);

endmodule

