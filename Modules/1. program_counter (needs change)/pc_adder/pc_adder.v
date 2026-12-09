module pc_adder ( 
    input [31:0] current_pc,
    output wire [31:0] next_pc
);
    assign next_pc = current_pc + 4;
endmodule