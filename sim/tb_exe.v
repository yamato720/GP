`timescale 1ns/1ns
module tb_exe();

reg             sys_clk     ;
reg             sys_rst_n   ;
reg     [31:0]  instruction ;

wire    [7:0]   A_addr      ;
wire    [7:0]   B_addr      ;
wire    [7:0]   len         ;
wire    [5:0]   opcode      ;
wire    [1:0]   alop        ;


wire    [31:0]  out_res     ;
wire    [7:0]   addr_res    ;
wire            wr_res_en   ;

initial
    begin
        sys_clk = 1'b0;
        sys_rst_n   <= 1'b0;
        instruction <= {6'b010000, 8'd12, 8'd12, 2'b00, 8'd9}; // 设置额外偏移量

        #30
        sys_rst_n   <= 1'b1;

        // 10ns等到上升沿，再60ns完成二型指令
        // #70
        // instruction <= {6'b010011, 8'h00, 8'h00, 2'b00, 8'd9};// 单独设置自定义累加前半

        // #60
        // instruction <= {6'b010011, 8'h44, 8'h7A, 2'b10, 8'd9};// 单独设置自定义累加后半

        #70
        instruction <= {6'b010010, 8'h00, 8'h00, 2'b00, 8'd190};// 同时设置自定义累加和结果写入地址前半

        #60
        instruction <= {6'b010010, 8'h44, 8'h7A, 2'b10, 8'd190};// 同时设置自定义累加和结果写入地址前半


        #60
        instruction <= {6'b100000, 8'd0, 8'd83, 2'b00, 8'd9}; // 普通点积

        #1200
        instruction <= {6'b100001, 8'd0, 8'd84, 2'b00, 8'd9}; // 上一结果累加

        #1200
        instruction <= {6'b100011, 8'd0, 8'd85, 2'b00, 8'd9};// 自定义上一结果累加

        #1200
        instruction <= {6'b100000, 8'd0, 8'd86, 2'b00, 8'd9};// 普通点积

        #1200
        instruction <= {6'b010100, 8'hAB, 8'h85, 2'b00, 8'd200};// 写Ram 134.67

        #1200
        instruction <= {6'b010100, 8'h43, 8'h06, 2'b11, 8'd200};// 写Ram 134.67

        #1200
        instruction <= {6'b010101, 8'h8F, 8'h5C, 2'b00, 8'd220};// 写Ram 35.89 写结果地址

        #1200
        instruction <= {6'b010101, 8'h42, 8'h0F, 2'b11, 8'd230};// 写Ram 35.89 写结果地址
 
        #1200
        instruction <= {6'b010111, 8'd200, 8'd230, 2'b11, 8'd230};// 读Ram 



    end

always #10 sys_clk = ~sys_clk;
assign opcode = instruction[31:26];
assign A_addr = instruction[25:18];
assign B_addr = instruction[17:10];
assign alop   = instruction[9:8];
assign len    = instruction[7:0];

exe exe_inst(
    .sys_clk     (sys_clk     ),
    .sys_rst_n   (sys_rst_n   ),
    .A_addr      (A_addr      ),
    .B_addr      (B_addr      ),
    .len         (len         ),
    .opcode      (opcode      ),
    .alop        (alop        ),

    .out_res     (out_res     ),
    .addr_res    (addr_res    ),
    .wr_res_en   (wr_res_en   )

);



endmodule