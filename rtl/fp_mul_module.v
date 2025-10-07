module fp_mul_module
#(
    parameter   RST_MAX     = 8'd255    ,
    parameter   SUM_START   = 8'd64     
)
(
    input   wire            sys_clk_1   ,
    input   wire            sys_clk_2   ,
    input   wire            sys_rst_n   ,
    input   wire    [31:0]  in_A        ,
    input   wire    [31:0]  in_B        ,
    input   wire            finish      ,
    input   wire            in_valid    ,
    input   wire            in_acc_sign ,
    
    output  wire    [31:0]  result_1_A  ,
    output  wire    [31:0]  result_1_B  ,
    output  wire    [31:0]  result_2_A  ,
    output  wire    [31:0]  result_2_B  ,
    output  wire    [31:0]  result_3_A  ,
    output  wire    [31:0]  result_3_B  ,
    output  wire    [31:0]  result_4_A  ,
    output  wire    [31:0]  result_4_B  ,
    output  wire    [31:0]  result_5_A  ,
    output  wire    [31:0]  result_5_B  ,
    output  wire    [31:0]  result_6_A  ,
    output  wire    [31:0]  result_6_B  ,
    output  wire    [31:0]  result_7_A  ,
    output  wire    [31:0]  result_7_B  ,
    output  wire    [31:0]  result_8_A  ,
    output  wire    [31:0]  result_8_B  ,
    
    output  wire            acc_sign    ,
    output  wire            clock_en_out,   
    output  wire            sendable    ,
    
    output  wire            save_sign   
   

);

wire    [31:0]  out_01_A    ; 
wire    [31:0]  out_01_B    ; 
wire    [31:0]  out_02_A    ; 
wire    [31:0]  out_02_B    ; 
wire    [31:0]  out_03_A    ; 
wire    [31:0]  out_03_B    ; 
wire    [31:0]  out_04_A    ; 
wire    [31:0]  out_04_B    ; 
wire    [31:0]  out_05_A    ; 
wire    [31:0]  out_05_B    ; 
wire    [31:0]  out_06_A    ; 
wire    [31:0]  out_06_B    ; 
wire    [31:0]  out_07_A    ; 
wire    [31:0]  out_07_B    ; 
wire    [31:0]  out_08_A    ; 
wire    [31:0]  out_08_B    ; 
wire    [31:0]  out_09_A    ; 
wire    [31:0]  out_09_B    ; 
wire    [31:0]  out_10_A    ; 
wire    [31:0]  out_10_B    ; 
wire    [31:0]  out_11_A    ; 
wire    [31:0]  out_11_B    ; 
wire    [31:0]  out_12_A    ; 
wire    [31:0]  out_12_B    ; 
wire    [31:0]  out_13_A    ; 
wire    [31:0]  out_13_B    ; 
wire    [31:0]  out_14_A    ; 
wire    [31:0]  out_14_B    ; 
wire    [31:0]  out_15_A    ; 
wire    [31:0]  out_15_B    ; 
wire    [31:0]  out_16_A    ; 
wire    [31:0]  out_16_B    ; 

wire            clock_en    ;




                            

fp_mult	fp_mult_inst_1 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_01_A      ),
	.datab      ( out_01_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_1_A    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_2 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_02_A      ),
	.datab      ( out_02_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_1_B    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_3 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_03_A      ),
	.datab      ( out_03_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_2_A    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_4 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_04_A      ),
	.datab      ( out_04_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_2_B    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_5 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_05_A      ),
	.datab      ( out_05_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_3_A    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_6 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_06_A      ),
	.datab      ( out_06_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_3_B    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_7 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_07_A      ),
	.datab      ( out_07_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_4_A    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_8 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_08_A      ),
	.datab      ( out_08_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_4_B    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_9 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_09_A      ),
	.datab      ( out_09_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_5_A    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_10 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_10_A      ),
	.datab      ( out_10_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_5_B    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_11 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_11_A      ),
	.datab      ( out_11_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_6_A    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_12 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_12_A      ),
	.datab      ( out_12_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_6_B    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_13 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_13_A      ),
	.datab      ( out_13_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_7_A    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_14 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_14_A      ),
	.datab      ( out_14_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_7_B    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_15 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_15_A      ),
	.datab      ( out_15_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_8_A    ),
	.underflow  (),
	.zero       ()
);

fp_mult	fp_mult_inst_16 (
	.aclr       ( ~sys_rst_n    ),
	.clk_en     ( clock_en      ),
	.clock      ( sys_clk_1     ),
	.dataa      ( out_16_A      ),
	.datab      ( out_16_B      ),
	.nan        (),
	.overflow   (),
	.result     ( result_8_B    ),
	.underflow  (),
	.zero       ()
);


fp_dual_input
#(
    .RST_MAX    (RST_MAX        ),
    .SUM_START  (SUM_START      )
)fp_dual_input_inst
(
    .sys_clk     (sys_clk_2     ),
    .sys_rst_n   (sys_rst_n     ),
    .in_A        (in_A          ),
    .in_B        (in_B          ),
    .finish      (finish        ),
    .in_valid    (in_valid      ),
    .in_acc_sign (in_acc_sign   ),
    
    .out_acc_sign(acc_sign      ),
    .sendable    (sendable      ),
    .clock_en    (clock_en      ),
    .save_sign   (save_sign     ),
    .sum_clock_en(clock_en_out  ),
    
    .out_01_A    (out_01_A      ),
    .out_01_B    (out_01_B      ),
    .out_02_A    (out_02_A      ),
    .out_02_B    (out_02_B      ),
    .out_03_A    (out_03_A      ),
    .out_03_B    (out_03_B      ),
    .out_04_A    (out_04_A      ),
    .out_04_B    (out_04_B      ),
    .out_05_A    (out_05_A      ),
    .out_05_B    (out_05_B      ),
    .out_06_A    (out_06_A      ),
    .out_06_B    (out_06_B      ),
    .out_07_A    (out_07_A      ),
    .out_07_B    (out_07_B      ),
    .out_08_A    (out_08_A      ),
    .out_08_B    (out_08_B      ),
    .out_09_A    (out_09_A      ),
    .out_09_B    (out_09_B      ),
    .out_10_A    (out_10_A      ),
    .out_10_B    (out_10_B      ),
    .out_11_A    (out_11_A      ),
    .out_11_B    (out_11_B      ),
    .out_12_A    (out_12_A      ),
    .out_12_B    (out_12_B      ),
    .out_13_A    (out_13_A      ),
    .out_13_B    (out_13_B      ),
    .out_14_A    (out_14_A      ),
    .out_14_B    (out_14_B      ),
    .out_15_A    (out_15_A      ),
    .out_15_B    (out_15_B      ),
    .out_16_A    (out_16_A      ),
    .out_16_B    (out_16_B      )
    
);


endmodule