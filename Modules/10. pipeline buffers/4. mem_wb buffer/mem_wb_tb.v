module mem_wb_tb ();
    reg clk, rst;
    reg RegWriteM;  
    reg [1:0] ResultSrcM; 
    reg [4:0] RdM;
    reg [31:0] ALUResultM, ReadDataM, PCPlus4M;
    wire RegWriteW;
    wire [1:0] ResultSrcW; 
    wire [4:0] RdW;
    wire [31:0] ALUResultW, ReadDataW, PCPlus4W;

    initial clk = 0;

    always begin 
        #5; clk = ~clk; 
    end

    initial begin
        $dumpfile ("mem_wb_wave.vcd");
        $dumpvars (0, mem_wb_tb);

        $display ("clk | rst | RegWriteM | ResultSrcM | RdM | ALUResultM | ReadDataM | PCPlus4M | RegWriteW | ResultSrcW | RdW | ALUResultW | ReadDataW | PCPlus4W");
        $monitor ("%t | %b | %b | %h | %h | %h | %h | %h | %b | %h | %h | %h | %h | %h", 
        $time, rst, RegWriteM, ResultSrcM, RdM, ALUResultM, ReadDataM, PCPlus4M, RegWriteW, ResultSrcW, RdW, ALUResultW, ReadDataW, PCPlus4W);

        rst = 1; RegWriteM = 1'b0; ResultSrcM = 2'b00; RdM = 5'd0; ALUResultM = 32'd0; ReadDataM = 32'd0; PCPlus4M = 32'd0; #10;
        rst = 0; RegWriteM = 1'b1; ResultSrcM = 2'b00; RdM = 5'd2; ALUResultM = 32'h00000005; ReadDataM = 32'h00000000; PCPlus4M = 32'h00000004; #10;
        rst = 0; RegWriteM = 1'b1; ResultSrcM = 2'b01; RdM = 5'd10; ALUResultM = 32'h0000000D; ReadDataM = 32'hDEADBEEF; PCPlus4M = 32'h00000008; #10;
        rst = 0; RegWriteM = 1'b1; ResultSrcM = 2'b10; RdM = 5'd1; ALUResultM = 32'h0000001C; ReadDataM = 32'h00000000; PCPlus4M = 32'h0000000C; #10;


        $finish;
    end

    mem_wb dut (clk, rst, RegWriteM, ResultSrcM, RdM, ALUResultM, ReadDataM, PCPlus4M, RegWriteW, ResultSrcW, RdW, ALUResultW, ReadDataW, PCPlus4W);
endmodule
