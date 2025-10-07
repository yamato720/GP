module fp_sum
(
    input   wire            sys_clk         ,
    input   wire            sys_rst_n       ,
        
    input   wire    [31:0]  in_11_A         ,
    input   wire    [31:0]  in_11_B         ,
    input   wire    [31:0]  in_12_A         ,
    input   wire    [31:0]  in_12_B         ,
    input   wire    [31:0]  in_13_A         ,
    input   wire    [31:0]  in_13_B         ,
    input   wire    [31:0]  in_14_A         ,
    input   wire    [31:0]  in_14_B         ,
    input   wire    [31:0]  in_15_A         ,
    input   wire    [31:0]  in_15_B         ,
    input   wire    [31:0]  in_16_A         ,
    input   wire    [31:0]  in_16_B         ,
    input   wire    [31:0]  in_17_A         ,
    input   wire    [31:0]  in_17_B         ,
    input   wire    [31:0]  in_18_A         ,
    input   wire    [31:0]  in_18_B         ,
        
        
    input   wire            acc_sign        ,
    input   wire    [31:0]  custom_last     ,
    input   wire            en_custom_last  ,
    input   wire            clock_en        ,
    input   wire            save_sign       ,
    
    output  reg     [31:0]  result_all
    
    
);

parameter latency = 7'd27;

wire    [31:0]  result_21_A ;
wire    [31:0]  result_21_B ;
wire    [31:0]  result_22_A ;
wire    [31:0]  result_22_B ;
wire    [31:0]  result_23_A ;
wire    [31:0]  result_23_B ;
wire    [31:0]  result_24_A ;
wire    [31:0]  result_24_B ;


wire    [31:0]  result_31_A ;
wire    [31:0]  result_31_B ;
wire    [31:0]  result_32_A ;
wire    [31:0]  result_32_B ;


wire    [31:0]  result_41_A ;
wire    [31:0]  result_41_B ;


wire    [31:0]  result_51_A ;
reg     [31:0]  result_51_B ; //last_buffer

wire    [31:0]  result_61_A ;      

reg     [31:0]  result_choose_4 ;
reg     [31:0]  result_choose_5 ;   

reg     [7:0]   last_counter    ;
reg     [31:0]  last            ;


always@(*)  result_choose_4 = result_51_A;
always@(*)  result_choose_5 = result_61_A;

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        result_all <= result_choose_4;
    else if(acc_sign == 1'b1)
        result_all <= result_choose_5;
    else
        result_all <= result_choose_4;

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        result_51_B <= 32'd0;
    else if(save_sign == 1'b1 && en_custom_last == 1'b1)
        result_51_B <= custom_last;
    else if(save_sign == 1'b1 && en_custom_last == 1'b0)
        result_51_B <= result_choose_5;
    else
        result_51_B <= result_51_B;

always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        last <= 32'd0;
    else if(last_counter == latency)
        last <= result_51_B;
    else
        last <= last;
        
always@(posedge sys_clk or negedge sys_rst_n)
    if(sys_rst_n == 1'b0)
        last_counter <= 1'b0;
    else if(clock_en == 1'b1)
        last_counter <= last_counter + 1;
    else
        last_counter <= 1'b0;


FP_ADD_SUB	FP_ADD_SUB_inst_11 
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (in_11_A         ),
	.datab          (in_11_B         ),
	.nan            (),
	.overflow       (),
	.result         (result_21_A),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_12 
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (in_12_A         ),
	.datab          (in_12_B         ),
	.nan            (),
	.overflow       (),
	.result         (result_21_B),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_13
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (in_13_A         ),
	.datab          (in_13_B         ),
	.nan            (),
	.overflow       (),
	.result         (result_22_A),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_14
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (in_14_A         ),
	.datab          (in_14_B         ),
	.nan            (),
	.overflow       (),
	.result         (result_22_B),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_15
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (in_15_A         ),
	.datab          (in_15_B         ),
	.nan            (),
	.overflow       (),
	.result         (result_23_A),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_16
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (in_16_A         ),
	.datab          (in_16_B         ),
	.nan            (),
	.overflow       (),
	.result         (result_23_B),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_17
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (in_17_A         ),
	.datab          (in_17_B         ),
	.nan            (),
	.overflow       (),
	.result         (result_24_A),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_18
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (in_18_A         ),
	.datab          (in_18_B         ),
	.nan            (),
	.overflow       (),
	.result         (result_24_B),
	.underflow      (),
	.zero           ()
);



FP_ADD_SUB	FP_ADD_SUB_inst_21
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (result_21_A    ),
	.datab          (result_21_B    ),
	.nan            (),
	.overflow       (),
	.result         (result_31_A    ),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_22
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (result_22_A    ),
	.datab          (result_22_B    ),
	.nan            (),
	.overflow       (),
	.result         (result_31_B    ),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_23
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (result_23_A    ),
	.datab          (result_23_B    ),
	.nan            (),
	.overflow       (),
	.result         (result_32_A    ),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_24
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (result_24_A    ),
	.datab          (result_24_B    ),
	.nan            (),
	.overflow       (),
	.result         (result_32_B    ),
	.underflow      (),
	.zero           ()
);



FP_ADD_SUB	FP_ADD_SUB_inst_31
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (result_31_A    ),
	.datab          (result_31_B    ),
	.nan            (),
	.overflow       (),
	.result         (result_41_A    ),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_32
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (result_32_A    ),
	.datab          (result_32_B    ),
	.nan            (),
	.overflow       (),
	.result         (result_41_B    ),
	.underflow      (),
	.zero           ()
);


FP_ADD_SUB	FP_ADD_SUB_inst_41
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (result_41_A    ),
	.datab          (result_41_B    ),
	.nan            (),
	.overflow       (),
	.result         (result_51_A    ),
	.underflow      (),
	.zero           ()
);

FP_ADD_SUB	FP_ADD_SUB_inst_51
(
	.aclr           (~sys_rst_n     ),
	.clk_en         (clock_en       ),
	.clock          (sys_clk        ),
	.dataa          (result_51_A    ),
	.datab          (last           ),
	.nan            (),
	.overflow       (),
	.result         (result_61_A    ),
	.underflow      (),
	.zero           ()
);


endmodule