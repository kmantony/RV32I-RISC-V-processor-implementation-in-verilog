module hazard_unit (
    input [4:0] Rs1D, Rs2D, Rs1E, Rs2E, RdE, RdM, RdW,
    input [1:0] ResultSrcE,
    input PCSrcE, RegWriteM, RegWriteW,
    output reg [1:0] FowardAE, FowardBE, 
    output wire StallF, StallD, FlushD, FlushE
);

    wire lwStall; 

    always @ (*) begin
        if ((Rs1E == RdM) && RegWriteM && (Rs1E != 5'b0))
            FowardAE = 2'b10;
        else if ((Rs1E == RdW) && RegWriteW && (Rs1E != 5'b0))
            FowardAE = 2'b01;
        else
            FowardAE = 2'b00;
    end

    always @ (*) begin
        if ((Rs2E == RdM) && RegWriteM && (Rs2E != 5'b0))
            FowardBE = 2'b10;
        else if ((Rs2E == RdW) && RegWriteW && (Rs2E != 5'b0))
            FowardBE = 2'b01;
        else
            FowardBE = 2'b00;
    end

    assign lwStall = (ResultSrcE[0]) && ((Rs1D == RdE) || (Rs2D == RdE)) && (RdE != 5'd0);

    assign StallF = lwStall;
    assign StallD = lwStall;
    assign FlushD = PCSrcE;
    assign FlushE = lwStall || PCSrcE; 
    
endmodule