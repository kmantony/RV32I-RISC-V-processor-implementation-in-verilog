module if_id_tb ();
    reg clk, rst;
    reg [31:0] RD, PCF, PCPlus4;
    wire [31:0] InstrD, PCD, PCPlus4D;
    initial clk = 0;

    always begin 
        #5; clk = ~clk; 
    end

    initial begin
        $dumpfile ("if_id_wave.vcd");
        $dumpvars (0, if_id_tb );

        $display ("time | rst | RD | PCF | PCPlus4 | InstrD | PCD | PCPlus4D");
        $monitor ("%t | %b | %h | %h | %h | %h | %h | %h", $time, rst, RD, PCF, PCPlus4, InstrD, PCD, PCPlus4D);

        rst = 1; RD = 32'd0; PCF = 32'd0; PCPlus4 = 32'd0; #10;
        rst = 0; RD = 32'h00000000; PCF = 32'h00000004; PCPlus4 = 32'h00500113; #10;
        rst = 0; RD = 32'h00000004; PCF = 32'h00000008; PCPlus4 = 32'h00C00193; #10;
        rst = 0; RD = 32'h00000008; PCF = 32'h0000000C; PCPlus4 = 32'h00310233; #10;

        $finish;
    end

    if_id dut (clk, rst, RD, PCF, PCPlus4, InstrD, PCD, PCPlus4D);

endmodule