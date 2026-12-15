module id_ex_tb ();
    reg clk, rst;
    reg  RegWriteD, MemWriteD, JmupD, BranchD, ALUSrcD; 
    reg [1:0] ResultSrcD; 
    reg [2:0] ALUControlD;
    reg [4:0] RdD;
    reg [31:0] RD1, RD2, PCD, ImmExtD, PCPlus4D;
    wire RegWriteE, MemWriteE, JmupE, BranchE, ALUSrcE;
    wire [1:0] ResultSrcE;
    wire [2:0] ALUControlE;
    wire [4:0] RdE;
    wire [31:0] RD1E, RD2E, PCE, ImmExtE, PCPlus4E;

    initial clk = 0;

    always begin 
        #5; clk = ~clk; 
    end

    initial begin
        $dumpfile ("id_ex_wave.vcd");
        $dumpvars (0, id_ex_tb);

        $display ("time | rst | RegWriteD | MemWriteD | JmupD | BranchD | ALUSrcD | ResultSrcD | ALUControlD | RdD | RD1 | RD2 | PCD | ImmExtD | PCPlus4D | RegWriteE | MemWriteE | JmupE | BranchE | ALUSrcE | ResultSrcE | ALUControlE | RdE | RD1E | RD2E | PCE | ImmExtE | PCPlus4E");
        $monitor ("%t | %b | %b | %b | %b | %b | %b | %h | %h | %h | %h | %h | %h | %h | %h | %b | %b | %b | %b | %b | %h | %h | %h | %h | %h | %h | %h | %h", 
                  $time, rst, RegWriteD, MemWriteD, JmupD, BranchD, ALUSrcD, ResultSrcD, ALUControlD, RdD, RD1, RD2, PCD, ImmExtD, PCPlus4D, 
                  RegWriteE, MemWriteE, JmupE, BranchE, ALUSrcE, ResultSrcE, ALUControlE, RdE, RD1E, RD2E, PCE, ImmExtE, PCPlus4E);

        rst = 1;
        RegWriteD = 0; MemWriteD = 0; JmupD = 0; BranchD = 0; ALUSrcD = 0;
        ResultSrcD = 2'b00; ALUControlD = 3'b000; RdD = 5'd0;
        RD1 = 32'd0; RD2 = 32'd0; PCD = 32'd0; ImmExtD = 32'd0; PCPlus4D = 32'd0; #10;

        rst = 0;
        RegWriteD = 1'b1; MemWriteD = 1'b0; JmupD = 1'b0; BranchD = 1'b0; ALUSrcD = 1'b1;
        ResultSrcD = 2'b00; ALUControlD = 3'b000; RdD = 5'd2;
        RD1 = 32'h00000000; RD2 = 32'h00000000; PCD = 32'h00000000; ImmExtD = 32'h00000005; PCPlus4D = 32'h00000004; #10;

        rst = 0;
        RegWriteD = 1'b1; MemWriteD = 1'b0; JmupD = 1'b0; BranchD = 1'b0; ALUSrcD = 1'b1;
        ResultSrcD = 2'b01; ALUControlD = 3'b000; RdD = 5'd10;
        RD1 = 32'h00000005; RD2 = 32'h00000000; PCD = 32'h00000004; ImmExtD = 32'h00000008; PCPlus4D = 32'h00000008; #10;

        rst = 0;
        RegWriteD = 1'b0; MemWriteD = 1'b0; JmupD = 1'b0; BranchD = 1'b1; ALUSrcD = 1'b0;
        ResultSrcD = 2'b00; ALUControlD = 3'b001; RdD = 5'd0;
        RD1 = 32'h00000005; RD2 = 32'h00000005; PCD = 32'h00000008; ImmExtD = 32'h00000010; PCPlus4D = 32'h0000000C; #10;

        $finish;
    end

    id_ex dut (clk, rst, RegWriteD, MemWriteD, JmupD, BranchD, ALUSrcD, ResultSrcD, ALUControlD, 
    RdD, RD1, RD2, PCD, ImmExtD, PCPlus4D,
    RegWriteE, MemWriteE, JmupE, BranchE, ALUSrcE, ResultSrcE, ALUControlE, RdE, 
    RD1E, RD2E, PCE, ImmExtE, PCPlus4E);

endmodule
