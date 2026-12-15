module ex_mem_tb ();
    reg clk, rst;
    reg  RegWriteE, MemWriteE;
    reg [1:0] ResultSrcE;
    reg [4:0] RdE;
    reg [31:0] ALUResultE, WriteDataE, PCPlus4E;
    wire  RegWriteM, MemWriteM; 
    wire [1:0] ResultSrcM;
    wire [4:0] RdM;
    wire [31:0] ALUResultM, WriteDataM, PCPlus4M;

    initial clk = 0;

    always begin 
        #5; clk = ~clk; 
    end

    initial begin
        $dumpfile ("ex_mem_wave.vcd");
        $dumpvars (0, ex_mem_tb);

        $display ("time | rst |  RegWriteE | MemWriteE | ResultSrcE | RdE | ALUResultE | WriteDataE | PCPlus4E | RegWriteM | MemWriteM | ResultSrcM | RdM | ALUResultM | WriteDataM | PCPlus4M");
        $monitor ("%t | %b | %b | %b | %h | %h | %h | %h | %h | %b | %b | %h | %h | %h | %h | %h", 
        $time, rst,  RegWriteE, MemWriteE, ResultSrcE, RdE, ALUResultE, WriteDataE, PCPlus4E, RegWriteM, MemWriteM, ResultSrcM, RdM, ALUResultM, WriteDataM, PCPlus4M);

        rst = 1; RegWriteE = 1'b0; MemWriteE = 1'b0; ResultSrcE = 2'b00; RdE = 5'd0; ALUResultE = 32'd0; WriteDataE = 32'd0; PCPlus4E = 32'd0; #10;
        rst = 0; RegWriteE = 1'b1; MemWriteE = 1'b0; ResultSrcE = 2'b00; RdE = 5'd2; ALUResultE = 32'h00000005; WriteDataE = 32'h00000000; PCPlus4E = 32'h00000004; #10;
        rst = 0; RegWriteE = 1'b1; MemWriteE = 1'b0; ResultSrcE = 2'b01; RdE = 5'd10; ALUResultE = 32'h0000000D; WriteDataE = 32'h00000000; PCPlus4E = 32'h00000008; #10;
        rst = 0; RegWriteE = 1'b0; MemWriteE = 1'b1; ResultSrcE = 2'b00; RdE = 5'd0; ALUResultE = 32'h00000011; WriteDataE = 32'hDEADBEEF; PCPlus4E = 32'h0000000C; #10;

        $finish;
    end

    ex_mem dut (clk, rst, RegWriteE, MemWriteE, ResultSrcE, RdE, ALUResultE, WriteDataE, PCPlus4E,
    RegWriteM, MemWriteM, ResultSrcM, RdM, ALUResultM, WriteDataM, PCPlus4M);

endmodule
