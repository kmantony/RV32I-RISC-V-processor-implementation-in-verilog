module data_memory (
    input clk, rst, memwrite,
    input [31:0] alu_result, write_data,
    output [31:0] RD
);
    reg [31:0] data_mem [0:63];
    integer i;

    //memwrite is high only during sw instruction and aluresult will be a multiple of 4
    assign RD = (rst)? {32{1'b0}} : data_mem[alu_result[31:2]];

    always @ (posedge clk, posedge rst)
        if (rst) begin
            for (i=0; i<64; i=i+1) begin
                data_mem [i] <= {32{1'b0}};
            end
        end
        else if (memwrite) begin
            data_mem [alu_result[31:2]] <= write_data; 
        end
endmodule