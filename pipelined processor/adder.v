module adder ( 
    input [31:0] in1, in2,
    output wire [31:0] sum
);
    assign sum = in1 + in2;
endmodule