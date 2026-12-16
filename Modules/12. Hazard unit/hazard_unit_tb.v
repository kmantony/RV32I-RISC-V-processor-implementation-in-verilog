module hazard_unit_tb ();
    reg [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdE, RdM, RdW;
    reg [1:0] ResultSrcE;
    reg PCSrcE, RegWriteM, RegWriteW;
    wire [1:0] FowardAE, FowardBE; 
    wire StallF, StallD, FlushD, FlushE;
    initial begin 
        $dumpfile ("hazard_unit_wave.vcd");
        $dumpvars (0, hazard_unit_tb);

        $display ("time | Rs1D | Rs2D | Rs1E | Rs2E | RdE | RdM | RdW | ResultSrcEreg | PCSrcE | RegWriteM | RegWriteW | FowardAE | FowardBE | StallF | StallD | FlushD");
        $monitor ("%t | %h | %h | %h | %h | %h | %h | %h | %b | %b | %b | %b | %b | %b | %b | %b | %b | %b", 
        $time, Rs1D, Rs2D, Rs1E, Rs2E, RdE, RdM, RdW, ResultSrcE, PCSrcE, RegWriteM, RegWriteW, FowardAE, FowardBE, StallF, StallD, FlushD, FlushE);
        
        Rs1D = 5'd1; Rs2D = 5'd2; Rs1E = 5'd3; Rs2E = 5'd4; RdE = 5'd5; RdM = 5'd6; RdW = 5'd7; ResultSrcE = 2'b00; PCSrcE = 1'b0; RegWriteM = 1'b1; RegWriteW = 1'b1; #10;
        Rs1D = 5'd1; Rs2D = 5'd2; Rs1E = 5'd3; Rs2E = 5'd4; RdE = 5'd5; RdM = 5'd3; RdW = 5'd7; ResultSrcE = 2'b00; PCSrcE = 1'b0; RegWriteM = 1'b1; RegWriteW = 1'b0; #10;  
        Rs1D = 5'd1; Rs2D = 5'd2; Rs1E = 5'd3; Rs2E = 5'd4; RdE = 5'd5; RdM = 5'd6; RdW = 5'd4; ResultSrcE = 2'b00; PCSrcE = 1'b0; RegWriteM = 1'b0; RegWriteW = 1'b1; #10;  
        Rs1D = 5'd1; Rs2D = 5'd2; Rs1E = 5'd3; Rs2E = 5'd4; RdE = 5'd5; RdM = 5'd3; RdW = 5'd3; ResultSrcE = 2'b00; PCSrcE = 1'b0; RegWriteM = 1'b1; RegWriteW = 1'b1; #10;
        Rs1D = 5'd1; Rs2D = 5'd2; Rs1E = 5'd0; Rs2E = 5'd0; RdE = 5'd5; RdM = 5'd0; RdW = 5'd0; ResultSrcE = 2'b00; PCSrcE = 1'b0; RegWriteM = 1'b1; RegWriteW = 1'b1; #10;  
        Rs1D = 5'd1; Rs2D = 5'd5; Rs1E = 5'd3; Rs2E = 5'd4; RdE = 5'd5; RdM = 5'd6; RdW = 5'd7; ResultSrcE = 2'b01; PCSrcE = 1'b0; RegWriteM = 1'b0; RegWriteW = 1'b0; #10;  
        Rs1D = 5'd1; Rs2D = 5'd2; Rs1E = 5'd3; Rs2E = 5'd4; RdE = 5'd5; RdM = 5'd6; RdW = 5'd7; ResultSrcE = 2'b00; PCSrcE = 1'b1; RegWriteM = 1'b0; RegWriteW = 1'b0; #10;  
      
        $finish;
    end

    hazard_unit dut (Rs1D, Rs2D, Rs1E, Rs2E, RdE, RdM, RdW, ResultSrcE, PCSrcE, RegWriteM, RegWriteW, FowardAE, FowardBE, StallF, StallD, FlushD, FlushE);
endmodule