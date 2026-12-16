module id_ex_tb ();
    reg clk, rst, clr;           
    reg  RegWriteD, MemWriteD, JmupD, BranchD, ALUSrcD; 
    reg [1:0] ResultSrcD; 
    reg [2:0] ALUControlD;
    reg [4:0] Rs1D, Rs2D, RdD;
    reg [31:0] RD1, RD2, PCD, ImmExtD, PCPlus4D;
    wire RegWriteE, MemWriteE, JmupE, BranchE, ALUSrcE;
    wire [1:0] ResultSrcE;
    wire [2:0] ALUControlE;
    wire [4:0] Rs1E, Rs2E, RdE;
    wire [31:0] RD1E, RD2E, PCE, ImmExtE, PCPlus4E;

    initial clk = 0;

    always begin 
        #5; clk = ~clk; 
    end

    initial begin
        $dumpfile ("id_ex_wave.vcd");
        $dumpvars (0, id_ex_tb);

        $display ("time | rst | clr | RegWriteD | MemWriteD | JmupD | BranchD | ALUSrcD | ResultSrcD | ALUControlD |Rs1D | Rs2D |RdD | RdD | RD1 | RD2 | PCD | ImmExtD | PCPlus4D | RegWriteE | MemWriteE | JmupE | BranchE | ALUSrcE | ResultSrcE | ALUControlE | Rs1E | Rs2E | RdE | RD1E | RD2E | PCE | ImmExtE | PCPlus4E");
         $monitor ("%t | %b | %b | %b | %b | %b | %b | %b | %b | %b | %h | %h | %h | %h | %h | %h | %h | %h | %b | %b | %b | %b | %b | %b | %b | %h | %h | %h | %h | %h | %h | %h | %h", 
                  $time, rst, clr, RegWriteD, MemWriteD, JmupD, BranchD, ALUSrcD, ResultSrcD, ALUControlD, Rs1D, Rs2D, RdD, RD1, RD2, PCD, ImmExtD, PCPlus4D, 
                  RegWriteE, MemWriteE, JmupE, BranchE, ALUSrcE, ResultSrcE, ALUControlE, Rs1E, Rs2E, RdE, RD1E, RD2E, PCE, ImmExtE, PCPlus4E);

        rst = 1; clr = 0;
        RegWriteD = 0; MemWriteD = 0; JmupD = 0; BranchD = 0; ALUSrcD = 0; ResultSrcD = 2'b00; ALUControlD = 3'b000; 
        Rs1D = 5'd0; Rs2D = 5'd0; RdD = 5'd0; RD1 = 32'd0; RD2 = 32'd0; PCD = 32'd0; ImmExtD = 32'd0; PCPlus4D = 32'd0; #10;

        rst = 0; clr = 0;
        RegWriteD = 1'b1; MemWriteD = 1'b0; JmupD = 1'b0; BranchD = 1'b0; ALUSrcD = 1'b1; ResultSrcD = 2'b00; ALUControlD = 3'b000; 
        Rs1D = 5'd1; Rs2D = 5'd0; RdD = 5'd2; RD1 = 32'h0000000A; RD2 = 32'h00000000; PCD = 32'h00000000; ImmExtD = 32'h00000005; PCPlus4D = 32'h00000004; #10;

        rst = 0; clr = 0;
        RegWriteD = 1'b1; MemWriteD = 1'b0; JmupD = 1'b0; BranchD = 1'b0; ALUSrcD = 1'b1; ResultSrcD = 2'b01; ALUControlD = 3'b000; 
        Rs1D = 5'd2; Rs2D = 5'd0; RdD = 5'd10; RD1 = 32'h0000000F; RD2 = 32'h00000000; PCD = 32'h00000004; ImmExtD = 32'h00000008; PCPlus4D = 32'h00000008; #10;

        rst = 0; clr = 1;
        RegWriteD = 1'b1; MemWriteD = 1'b1; JmupD = 1'b1; BranchD = 1'b1; ALUSrcD = 1'b1; ResultSrcD = 2'b10; ALUControlD = 3'b111; 
        Rs1D = 5'd10; Rs2D = 5'd5; RdD = 5'd7; RD1 = 32'h12345678; RD2 = 32'h87654321; PCD = 32'h00000008; ImmExtD = 32'h00000010; PCPlus4D = 32'h0000000C; #10;

        rst = 0; clr = 0;
        RegWriteD = 1'b1; MemWriteD = 1'b0; JmupD = 1'b0; BranchD = 1'b0; ALUSrcD = 1'b0; ResultSrcD = 2'b00; ALUControlD = 3'b010; 
        Rs1D = 5'd10; Rs2D = 5'd5; RdD = 5'd7; RD1 = 32'h00000020; RD2 = 32'h00000015; PCD = 32'h00000008; ImmExtD = 32'h00000000; PCPlus4D = 32'h0000000C; #10;

        $finish;
    end

    id_ex dut (clk, rst, clr, RegWriteD, MemWriteD, JmupD, BranchD, ALUSrcD, ResultSrcD, ALUControlD, 
    Rs1D, Rs2D, RdD, RD1, RD2, PCD, ImmExtD, PCPlus4D,
    RegWriteE, MemWriteE, JmupE, BranchE, ALUSrcE, ResultSrcE, ALUControlE, Rs1E, Rs2E, RdE, 
    RD1E, RD2E, PCE, ImmExtE, PCPlus4E);

endmodule
