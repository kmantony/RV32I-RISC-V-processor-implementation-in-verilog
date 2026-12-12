module data_memory_tb ();

    reg clk, rst, memwrite;
    reg [31:0] alu_result, write_data;
    wire [31:0] RD;

    initial clk = 0;

    always begin
        #5; clk = ~clk;
    end

    initial begin 
        $dumpfile ("data_memory_wave.vcd");
        $dumpvars (0, data_memory_tb);

        $display ("time | rst | memwrite | alu_result | write_data | RD");
        $monitor ("%t | %b | %b | %h | %h |%h", $time , rst, memwrite, alu_result, write_data, RD);

        rst = 1; memwrite = 0; alu_result = 32'd0; write_data = 32'd0; #10;

        //writing 
        rst = 0; memwrite = 1; alu_result = 32'd4; write_data = 32'd4; #10;
        rst = 0; memwrite = 1; alu_result = 32'd8; write_data = 32'd6; #10;

        //reading
        rst = 0; memwrite = 0; alu_result = 32'd4; write_data = 32'd0; #10;
        rst = 0; memwrite = 0; alu_result = 32'd8; write_data = 32'd0; #10;

        $finish;
    end

    data_memory dut (clk, rst, memwrite, alu_result, write_data, RD);

endmodule