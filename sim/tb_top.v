`timescale 1ns/1ns
module tb_top();


reg             sys_clk     ;
reg             sys_rst_n   ;

wire    [31:0]  mem_a       ;
wire    [31:0]  mem_b       ;
wire    [31:0]  result      ;
wire    [7:0]   addr_res    ;
wire            wr_res_en   ;


initial
    begin
        sys_clk = 1'b0;
        sys_rst_n   <= 1'b0;
        #30
        sys_rst_n <= 1'b1;

    end




always #10 sys_clk = ~sys_clk;



top top_inst(
    .sys_clk     (sys_clk     ),
    .sys_rst_n   (sys_rst_n   ),

    .mem_a       (mem_a       ),
    .mem_b       (mem_b       ),
    .result      (result      ),
    .addr_res    (addr_res    ),
    .wr_res_en   (wr_res_en   )

);

endmodule


