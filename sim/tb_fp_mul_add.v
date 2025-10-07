`timescale 1ns/1ns
module tb_fp_mul_add();

reg             clk_en_sig   ;
reg             clock_sig    ;    
reg   [31:0]    dataa_sig_1  ;
reg   [31:0]    datab_sig_1  ;

reg   [31:0]    dataa_sig_2  ;
reg   [31:0]    datab_sig_2  ;
reg             aclr_sig     ;

wire              nan_sig    ;
wire         overflow_sig    ;
wire  [31:0]   result_sig    ;
wire        underflow_sig    ;
wire             zero_sig    ;

reg             outflag     ; 

initial
    begin
        
        clk_en_sig  = 1'b1;
        clock_sig   = 1'b1;
        dataa_sig_1   = 32'b0;
        datab_sig_1   = 32'b0;
        dataa_sig_2   = 32'b0;
        datab_sig_2   = 32'b0;
        aclr_sig    = 1'b1;
        outflag     = 1'b0;
        
        #600
        aclr_sig    = 1'b0;
        dataa_sig_1           <=  32'h41400000    ; // 12
        datab_sig_1           <=  32'h41400000    ; // 12
        // ans:144                      0x43100000
        dataa_sig_2           <=  32'h41400000    ; // 12
        datab_sig_2           <=  32'h41400000    ; // 12
        // ans:144                      0x43100000
        #600            
        dataa_sig_1           <=  32'h415D1EB8    ; // 13.82
        datab_sig_1           <=  32'h415D1EB8    ; // 13.82
        // ans:190.9924                 0x433EFE0E
        dataa_sig_2           <=  32'h415D1EB8    ; // 13.82
        datab_sig_2           <=  32'h415D1EB8    ; // 13.82
        // ans:190.9924                 0x433EFE0E
        #600
        dataa_sig_1           <=  32'h43D33A75    ; // 422.4567
        datab_sig_1           <=  32'h445A1C39    ; // 872.441
        // ans:368568.5458047           0x48B3F711
        dataa_sig_2           <=  32'h43D33A75    ; // 422.4567
        datab_sig_2           <=  32'h445A1C39    ; // 872.441
        // ans:368568.5458047           0x48B3F711
        #600
        dataa_sig_1           <=  32'hC298E666    ; // -76.45
        datab_sig_1           <=  32'h415D1EB8    ; // 13.82
        // ans:-1056.539                0xC484113F
        dataa_sig_2           <=  32'hC298E666    ; // -76.45
        datab_sig_2           <=  32'h415D1EB8    ; // 13.82
        // ans:-1056.539                0xC484113F
        #600
        dataa_sig_1           <=  32'hC298E666    ; // -76.45
        datab_sig_1           <=  32'hC298E666    ; // -76.45
        // ans:5844.6025                0x45B6A4D2
        dataa_sig_2           <=  32'hC298E666    ; // -76.45
        datab_sig_2           <=  32'hC298E666    ; // -76.45
        // ans:5844.6025                0x45B6A4D2
        

    end

always #10 clock_sig = ~clock_sig;
always #600 outflag = ~outflag;

fp_mul_add fp_mul_add_inst
(
    .clk_en_sig     (    clk_en_sig)   ,
    .clock_sig      (    clock_sig )   ,
    .dataa_sig_1      (    dataa_sig_1 )   ,
    .datab_sig_1      (    datab_sig_1 )   ,
    .dataa_sig_2      (    dataa_sig_2 )   ,
    .datab_sig_2      (    datab_sig_2 )   ,
    
    .aclr_sig       (    aclr_sig  )   ,
                                 
    .nan_sig        (      nan_sig )   ,
    .overflow_sig   ( overflow_sig )   ,
    .result_sig     (   result_sig )   ,
    .underflow_sig  (underflow_sig )   ,
    .zero_sig       (     zero_sig )
    
    
);

endmodule