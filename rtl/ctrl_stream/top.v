module ins_fetch(
    input   wire            sys_clk     ,
    input   wire            sys_rst_n   ,
    input   wire            done        ,

    output  wire    [5:0]   opcode      ,
    output  wire    [7:0]   A_addr      ,
    output  wire    [7:0]   B_addr      ,
    output  wire    [1:0]   alop        ,
    output  wire    [7:0]   len         
);

reg     [7:0]   ins_addr;
wire    [31:0]  instruction;



assign opcode = instruction[31:26];
assign A_addr = instruction[25:18];
assign B_addr = instruction[17:10];
assign alop   = instruction[9:8];
assign len    = instruction[7:0];

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        ins_addr <= 8'd0;
    else if(done == 1'b1)
        ins_addr <= ins_addr + 1'b1;
    else
        ins_addr <= ins_addr;


ins_Ram	ins_Ram_inst 
(
	.address ( ins_addr ),
	.clock ( sys_clk ),
	.data (  ),
	.wren (  ),
	.q ( instruction )
);

endmodule



module top(
    input   wire            sys_clk     ,
    input   wire            sys_rst_n   ,

    output  wire    [31:0]  mem_a       ,
    output  wire    [31:0]  mem_b       ,
    output  wire    [31:0]  result      ,
    output  wire    [7:0]   addr_res    ,
    output  wire            wr_res_en

); 


wire    [7:0]   A_addr      ;
wire    [7:0]   B_addr      ;
wire    [7:0]   len         ;
wire    [5:0]   opcode      ;
wire    [1:0]   alop        ;

wire            done        ;



ins_fetch ins_fetch_inst(
    .sys_clk     (sys_clk     ),
    .sys_rst_n   (sys_rst_n   ),
    .done        (done        ),

    .opcode      (opcode      ),
    .A_addr      (A_addr      ),
    .B_addr      (B_addr      ),
    .alop        (alop        ),
    .len         (len         )
);

exe exe_inst(
    .sys_clk     (sys_clk),
    .sys_rst_n   (sys_rst_n),
    .A_addr      (A_addr),
    .B_addr      (B_addr),
    .len         (len),
    .opcode      (opcode),
    .alop        (alop),

    .out_res     (result),
    .addr_res    (addr_res),
    .wr_res_en   (wr_res_en),
    .done        (done),
    .mem_a       (mem_a)   ,
    .mem_b       (mem_b)


);






endmodule