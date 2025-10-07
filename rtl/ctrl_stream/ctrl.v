module ctrl
#(
    parameter   WR_CNT_MAX = 4'd5           ,
    parameter   LEN_EN_MAX = 4'd5
)
(
    input   wire            sys_clk         ,
    input   wire            sys_rst_n       ,
        
    input   wire    [7:0]   A_addr          ,
    input   wire    [7:0]   B_addr          ,
    input   wire    [7:0]   len             ,
        
    input   wire    [5:0]   opcode          ,
        
    input   wire    [1:0]   alop            ,
        
    input   wire            sendable_in     ,
        
    output  reg             finish          ,
    output  reg             out_valid       ,
    output  reg             out_acc         ,
    output  reg     [31:0]  out_custom_last ,
    output  reg             out_en_custom   ,
    
    output  reg             out_sys_clk     ,
    output  reg             done            ,
    
    output  reg     [7:0]   addr_a          ,  // 也负责写入地址
    output  reg     [7:0]   addr_b          ,
    output  reg     [31:0]  out_data        ,
    output  reg             wr_en           ,
    output  reg             wr_res_en       ,

    output  wire    [7:0]   addr_res        
    
    
    
);

reg             sendable_1      ;
reg     [3:0]   wr_counter      ;
reg     [3:0]   len_en_counter  ;

reg     [7:0]   A_addr_1        ;
reg     [7:0]   B_addr_1        ;
reg     [7:0]   len_1           ;
reg     [5:0]   opcode_1        ;
reg     [1:0]   alop_1          ;
    
reg     [7:0]   len_counter1    ;
reg     [7:0]   len_counter2    ;
reg     [7:0]   cmp             ;
reg     [7:0]   offset          ;  


reg     [15:0]  ins_data_rgt    ;
wire    [15:0]  ins_data_wire   ;




reg     [7:0]   res_addr        ;


always@(*) out_sys_clk <= sys_clk;

assign  addr_res = res_addr;

always@(posedge sys_clk) 
    sendable_1 <= sendable_in;
    

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        cmp <= 8'b1;
    else
        cmp <= len_1 ^ len_counter1;
    

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        wr_counter <= WR_CNT_MAX - 1'b1;
    else if(opcode == 6'd0)
        wr_counter <= WR_CNT_MAX - 1'b1;
    else if(sendable_in == 1'b1 && sendable_1 == 1'b0)
        wr_counter <= 4'b1;
    else if(wr_counter < WR_CNT_MAX && wr_counter != 4'b0)
        wr_counter <= wr_counter + 1'b1;
    else if(opcode_1[5] == 1'b0 && wr_counter == WR_CNT_MAX)
        wr_counter <= 4'b1;                         // 设置、读写类
    else if(cmp == 8'd0 && opcode_1[5] == 1'b1)
        wr_counter <= 4'b0;
    else
        wr_counter <= wr_counter;
        
always@(posedge sys_clk or negedge sys_rst_n) // 初始化、同步指令
    if(sys_rst_n == 1'b0)
        begin
            A_addr_1 <= 8'b0;
            B_addr_1 <= 8'b0;
            len_1 <= 8'b11;
            opcode_1 <= 6'b0;
            alop_1 <= 2'b0;
            
        end
    else if(wr_counter == WR_CNT_MAX - 1'b1)
        begin
            A_addr_1    <= A_addr   ;
            B_addr_1    <= B_addr   ;
            len_1       <= len      ;
            opcode_1    <= opcode   ;
            alop_1      <= alop     ;
            
        end
    else
        begin
            A_addr_1    <= A_addr_1 ;
            B_addr_1    <= B_addr_1 ;
            len_1       <= len_1    ;
            opcode_1    <= opcode_1 ;
            alop_1      <= alop_1   ;
        end
    
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        len_en_counter <= 4'b0;
    else if(wr_counter == WR_CNT_MAX - 1)
        len_en_counter <= 4'b0;
    else if(opcode_1[5] == 1'b1 && len_en_counter == LEN_EN_MAX)
        len_en_counter <= 4'b0;
    else if(opcode_1[5] == 1'b1 && len_en_counter < LEN_EN_MAX && wr_counter == WR_CNT_MAX)
        len_en_counter <= len_en_counter + 1'b1;
    else
        len_en_counter <= len_en_counter;
      
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        len_counter1 <= 8'b0;
    else if(cmp == 8'b0)
        len_counter1 <= 8'b0;
    else if(wr_counter == WR_CNT_MAX && opcode_1[5] == 1'b1 && len_en_counter == LEN_EN_MAX - 1)
        len_counter1 <= len_counter1 + 1'b1;
    else
        len_counter1 <= len_counter1;

        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        len_counter2 <= 8'b0;
    else if(cmp == 8'b0)
        len_counter2 <= 8'b0;
    else if(wr_counter == WR_CNT_MAX && opcode_1[5] == 1'b1 && len_en_counter == LEN_EN_MAX && len_counter1 != 8'd0)
        len_counter2 <= len_counter2 +  offset;
    else
        len_counter2 <= len_counter2;

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        out_valid <= 1'b0;
    else if(len_en_counter == LEN_EN_MAX)
        out_valid <= 1'b1;
    else
        out_valid <= 1'b0;
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        addr_a <= 8'b0;
    else if(opcode_1[5] == 1'b1 && wr_counter < WR_CNT_MAX)
        addr_a <= res_addr;
    else if({opcode_1[4], opcode_1[2:1]} == 3'b110)
        addr_a <= len_1;
    else if(opcode_1[5] == 1'b1 && wr_counter == WR_CNT_MAX)
        addr_a <= A_addr_1 + len_counter1;
    else 
        addr_a <= A_addr_1;
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        addr_b <= 8'b0;
    else if(opcode_1[5] == 1'b1 && wr_counter < WR_CNT_MAX)
        addr_b <= res_addr;
    else if(opcode_1[5] == 1'b1 && wr_counter == WR_CNT_MAX)
        addr_b <= B_addr_1 + len_counter2;
    else 
        addr_b <= B_addr_1;


    
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        finish <= 1'b0;
    else if(cmp == 8'b0 && opcode_1[5] == 1'b1)
        finish <= 1'b1;
    else
        finish <= 1'b0;
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        done <= 1'b0;
    else if(wr_counter == 4'b1 && opcode != 6'd0)
        done <= 1'b1;
    else
        done <= 1'b0;
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        out_data <= 1'b0;
    else
        out_data <=  {ins_data_wire, ins_data_rgt} ;
    
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)   
        wr_en <= 1'b0;
    else if({opcode_1[5], opcode_1[2:1]} == 3'b010 && alop_1[0] == 1'b1 && wr_counter == WR_CNT_MAX - 4'd2)
        wr_en <= 1'b1;
    else
        wr_en <= 1'b0;

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)   
        wr_res_en <= 1'b0;
    else if(opcode_1[5] == 1'b1 && wr_counter == WR_CNT_MAX - 4'd2)
        wr_res_en <= 1'b1;
    else
        wr_res_en <= 1'b0;

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)  
        res_addr <= 8'd180;
    else if(({opcode_1[5], opcode_1[2:1]} == 3'b010 && alop_1[1] == 1'b0 && wr_counter == 4'b1) ||
            ({opcode_1[5], opcode_1[2:1]} == 3'b001 && wr_counter == 4'b1)
            )
        res_addr <= len_1;
    else if(wr_counter == WR_CNT_MAX - 1 && opcode_1[5] == 1'b1)
        res_addr <= res_addr + 1'b1;
    else
        res_addr <= res_addr;
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        out_custom_last <= 32'b0;
    else if(
            ({opcode_1[5], opcode_1[2:1]} == 3'b001 && alop_1[1] == 1'b0 && wr_counter == 4'b1)
            )
        out_custom_last[15:0] <= {A_addr_1, B_addr_1};
    else if(
            ({opcode_1[5], opcode_1[2:1]} == 3'b001 && alop_1[1] == 1'b1 && wr_counter == 4'b1)
            )
        out_custom_last[31:16] <= {A_addr_1, B_addr_1};
    else
        out_custom_last <= out_custom_last;
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        offset <= 8'b1;
    else if({opcode_1[5], opcode_1[2:1]} == 3'b000 && wr_counter == 4'b1)
        offset <= len_1;
    else
        offset <= offset;

assign  ins_data_wire = {A_addr_1, B_addr_1};

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        ins_data_rgt <= 16'b0;
    else if(
            ({opcode_1[4], opcode_1[2:1]} == 3'b110 && alop_1[1] == 1'b0)
            )
        ins_data_rgt <= {A_addr_1, B_addr_1};
    else
        ins_data_rgt <= ins_data_rgt;
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        out_en_custom <= 1'b0;
    else if({opcode_1[5], opcode_1[1]} == 2'b10)
        out_en_custom <= 1'b0;
    else if({opcode_1[5], opcode_1[1]} == 2'b11)
        out_en_custom <= 1'b1;
    else
        out_en_custom <= out_en_custom;
    
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        out_acc <= 1'b0;
    else if({opcode_1[5], opcode_1[0]} == 2'b10)
        out_acc <= 1'b0;
    else if({opcode_1[5], opcode_1[1:0]} == 3'b101)
        out_acc <= 1'b1;
    else
        out_acc <= out_acc;


endmodule