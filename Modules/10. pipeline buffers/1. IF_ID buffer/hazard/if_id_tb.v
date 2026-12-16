module if_id_tb ();
    reg clk, rst , en, clr;
    reg [31:0] RD, PCF, PCPlus4;
    wire [31:0] InstrD, PCD, PCPlus4D;
    initial clk = 0;

    always begin 
        #5; clk = ~clk; 
    end

    initial begin
        $dumpfile ("if_id_wave.vcd");
        $dumpvars (0, if_id_tb );

        $display ("time | rst | en | clr | RD | PCF | PCPlus4 | InstrD | PCD | PCPlus4D");
        $monitor ("%t | %b | %b | %b | %h | %h | %h | %h | %h | %h", $time, rst, en, clr, RD, PCF, PCPlus4, InstrD, PCD, PCPlus4D);

        rst = 1; en = 0; clr = 0; RD = 32'h00000000; PCF = 32'h00000000; PCPlus4 = 32'h00000000; #10;
        rst = 0; en = 1; clr = 0; RD = 32'h00500113; PCF = 32'h00000000; PCPlus4 = 32'h00000004; #10;
        rst = 0; en = 1; clr = 0; RD = 32'h00C00193; PCF = 32'h00000004; PCPlus4 = 32'h00000008; #10;
        rst = 0; en = 0; clr = 0; RD = 32'h00310233; PCF = 32'h00000008; PCPlus4 = 32'h0000000C; #10;
        rst = 0; en = 1; clr = 0; RD = 32'h00310233; PCF = 32'h00000008; PCPlus4 = 32'h0000000C; #10;
        rst = 0; en = 1; clr = 1; RD = 32'h004182B3; PCF = 32'h0000000C; PCPlus4 = 32'h00000010; #10;

        $finish;
    end

    if_id dut (clk, rst, en, clr, RD, PCF, PCPlus4, InstrD, PCD, PCPlus4D);

endmodule