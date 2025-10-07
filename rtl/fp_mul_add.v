module fp_mul_add
(
    input   wire            clk_en_sig   ,
    input   wire            clock_sig    ,
    
    input   wire  [31:0]    dataa_sig_1    ,
    input   wire  [31:0]    datab_sig_1    ,
    
    input   wire  [31:0]    dataa_sig_2    ,
    input   wire  [31:0]    datab_sig_2    ,
    
    
    input   wire            aclr_sig     ,
    
    output  wire              nan_sig    ,
    output  wire         overflow_sig    ,
    output  wire  [31:0]   result_sig    ,
    output  wire        underflow_sig    ,
    output  wire             zero_sig
    
    
);

wire                  nan_sig_M1    ;
wire             overflow_sig_M1    ;
wire            underflow_sig_M1    ;
wire                 zero_sig_M1    ;

wire                  nan_sig_A1    ;
wire             overflow_sig_A1    ;
wire  [31:0]       result_sig_A1    ;
wire            underflow_sig_A1    ;
wire                 zero_sig_A1    ;

wire  [31:0]    dataa_sig_A1;
wire  [31:0]    datab_sig_A1;


assign       nan_sig =       nan_sig_A1;
assign  overflow_sig =  overflow_sig_A1;
assign    result_sig =    result_sig_A1;
assign underflow_sig = underflow_sig_A1;
assign      zero_sig =      zero_sig_A1;



fp_mult	fp_mult_inst_1 (
	.aclr       ( aclr_sig      ),
	.clk_en     ( clk_en_sig    ),
	.clock      ( clock_sig     ),
	.dataa      ( dataa_sig_1     ),
	.datab      ( datab_sig_1     ),
	.nan        (      nan_sig_M1),
	.overflow   ( overflow_sig_M1),
	.result     (    dataa_sig_A1),
	.underflow  (underflow_sig_M1),
	.zero       (     zero_sig_M1)
	);
    
fp_mult	fp_mult_inst_2 (
	.aclr       ( aclr_sig      ),
	.clk_en     ( clk_en_sig    ),
	.clock      ( clock_sig     ),
	.dataa      ( dataa_sig_2     ),
	.datab      ( datab_sig_2     ),
	.nan        (      nan_sig_M1),
	.overflow   ( overflow_sig_M1),
	.result     (    datab_sig_A1),
	.underflow  (underflow_sig_M1),
	.zero       (     zero_sig_M1)
	);


FP_ADD_SUB	FP_ADD_SUB_inst_1 (
	.aclr       ( aclr_sig      ),
	.clk_en     ( clk_en_sig    ),
	.clock      ( clock_sig     ),
	.dataa      ( dataa_sig_A1     ),
	.datab      ( datab_sig_A1     ),
	.nan        (      nan_sig_A1),
	.overflow   ( overflow_sig_A1),
	.result     (   result_sig_A1),
	.underflow  (underflow_sig_A1),
	.zero       (     zero_sig_A1)
	);

endmodule