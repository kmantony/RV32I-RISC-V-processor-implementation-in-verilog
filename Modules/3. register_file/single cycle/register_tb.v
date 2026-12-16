module register_tb ();

    reg clk, rst, regwrite;
    reg [4:0] rs1, rs2, rd;
    reg [31:0] wd;
    wire [31:0] rd1, rd2;

    initial clk = 0;

    always begin 
        #5; clk = ~clk;
    end

    initial begin 
        $dumpfile ("register_wave.vcd");
        $dumpvars (0, register_tb);

        $display ("time | rst | regwrite | rs1 | rs2 | rd | wd | rd1 | rd2");
        $monitor ("%t | %b | %b | %h | %h | %h | %h| %h | %h", $time, rst, regwrite, rs1, rs2, rd, wd, rd1, rd2);

        rst = 1; regwrite = 0; rs1 = 5'd0; rs2 = 5'd0; rd = 5'd0; wd = 32'd0;  #10; 

        //writing
        rst = 0; regwrite = 1; rs1 = 5'd0; rs2 = 5'd0; rd = 5'd0; wd = 32'd34;  #10;
        rst = 0; regwrite = 1; rs1 = 5'd0; rs2 = 5'd0; rd = 5'd2; wd = 32'd69;  #10;
        rst = 0; regwrite = 1; rs1 = 5'd0; rs2 = 5'd0; rd = 5'd3; wd = 32'd23;  #10;

        //reading
        rst = 0; regwrite = 0; rs1 = 5'd0; rs2 = 5'd0; rd = 5'd0; wd = 32'd0;  #10;
        rst = 0; regwrite = 0; rs1 = 5'd3; rs2 = 5'd2; rd = 5'd0; wd = 32'd0;  #10;
        rst = 0; regwrite = 0; rs1 = 5'd2; rs2 = 5'd3; rd = 5'd0; wd = 32'd0;  #10;

        $finish;
    end

    register dut (clk, rst, regwrite, rs1, rs2, rd, wd, rd1, rd2);
endmodule
