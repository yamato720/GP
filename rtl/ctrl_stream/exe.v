module exe(
    input   wire            sys_clk     ,
    input   wire            sys_rst_n   ,
    input   wire    [7:0]   A_addr      ,
    input   wire    [7:0]   B_addr      ,
    input   wire    [7:0]   len         ,
    input   wire    [5:0]   opcode      ,
    input   wire    [1:0]   alop        ,

    output  wire    [31:0]  out_res     ,
    output  wire    [7:0]   addr_res    ,
    output  wire            wr_res_en   ,
    output  wire            done        ,
    output  wire    [31:0]  mem_a       ,
    output  wire    [31:0]  mem_b

);

wire            sendable        ;
wire            finish          ;
wire            out_valid       ;
wire            out_acc         ;
wire    [31:0]  out_custom_last ;
wire            out_en_custom   ;
wire            out_sys_clk     ;
wire    [7:0]   addr_a          ; 
wire    [7:0]   addr_b          ;
wire    [31:0]  out_data        ;
wire            wr_en           ;

wire    [31:0]  mem_out_a       ;
wire    [31:0]  mem_out_b       ;

wire    [63:0]  mem_data_a       ;
wire    [63:0]  mem_data_b       ;

wire    [31:0]  in_A            ;
wire    [31:0]  in_B            ;

assign mem_data_a = {mem_out_a, mem_out_b};
assign mem_data_b = {mem_out_b, mem_out_b};

assign in_A = mem_data_a[31:0];
assign in_B = mem_data_b[31:0];

assign mem_a = mem_data_a[63:32];
assign mem_b = mem_data_b[63:32];



ctrl
#(
    .WR_CNT_MAX(4'd3    )          ,
    .LEN_EN_MAX(4'd3    ) 
)ctrl_inst
(
    .sys_clk         (sys_clk         ),
    .sys_rst_n       (sys_rst_n       ),
    
    .A_addr          (A_addr          ),
    .B_addr          (B_addr          ),
    .len             (len             ),
    
    .opcode          (opcode          ),
    
    .alop            (alop            ),
    
    .sendable_in     (sendable       ),
    
    .finish          (finish          ),
    .out_valid       (out_valid       ),
    .out_acc         (out_acc         ),
    .out_custom_last (out_custom_last ),
    .out_en_custom   (out_en_custom   ),
    
    .out_sys_clk     (out_sys_clk     ),
    .done            (done            ),
    
    .addr_a          (addr_a          ),  // 也负责写入地址
    .addr_b          (addr_b          ),
    .out_data        (out_data        ),
    .wr_en           (wr_en           ),
    .wr_res_en       (wr_res_en       ),

    
    .addr_res        (addr_res        )

);


Ram	Ram_inst 
(
    .aclr (),
    .address_a ( addr_a ),
    .address_b ( addr_b ),
    .clock ( sys_clk ),
    .data_a ( out_data ),
    .data_b (),
    .wren_a (wr_en),
    .wren_b (),
    .q_a ( mem_out_a ),
    .q_b ( mem_out_b )
);





fp_mul_sum_module
#(
    .RST_MAX    (8'd42),// 此时整个点积结束
    .SUM_START  (8'd6)  // 0时完成置零，5时完成并行乘，然后开始累加
)fp_mul_sum_module_inst
(
    .sys_clk_1   (out_sys_clk),
    .sys_clk_2   (sys_clk    ),
    .sys_rst_n   (sys_rst_n  ),
    .in_A        (in_A       ),
    .in_B        (in_B       ),
    .finish      (finish     ),
    .in_valid    (out_valid   ),
    .in_acc_sign (out_acc),
    .custom_last   (out_custom_last   ) ,
    .en_custom_last(out_en_custom) ,
    
    .result_all  (out_res       ),
    .sendable    (sendable   )
);





endmodule