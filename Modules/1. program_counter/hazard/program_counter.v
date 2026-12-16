module program_counter (
    input clk, rst, en,  //en = ~StallF
    input [31:0] pc_in,
    output reg [31:0] pc_out
);
    always @ (posedge clk, posedge rst) begin
      if (rst)
        pc_out <= {32{1'b0}};
      else if (en)
        pc_out <= pc_in;
    end
endmodule