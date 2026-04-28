
module yc422_rgb
(
  input          rst_ni,          
  input          pxclk_i,        
  input          cb_cr_first_en_i,//0:cb first; 1:cr first,  default:0
                  
  input          ycbcr422_vs_i,   
  input          ycbcr422_hs_i,   
  input          ycbcr422_de_i,   
  input  [15:0]  ycbcr422_data_i, //{Y,C}£¬Ê±Ðò{Y1,Cb1},{Y2,Cr1},{Y3,Cb3},{Y4,Cr3},......
              
  output         rgb_vs_o,        
  output         rgb_hs_o,        
  output         rgb_de_o,     //---- delay 6 clock     
  output [7:0]   rgb_r_o,         
  output [7:0]   rgb_g_o,         
  output [7:0]   rgb_b_o         
);

//===================================================
  wire        yc444_de  ;
  wire        yc444_hs  ;
  wire        yc444_vs  ;
  wire [7:0]  yc444_y   ;
  wire [7:0]  yc444_cb  ;
  wire [7:0]  yc444_cr  ;

//========================================================================
//yc422 to yc444
yc422_yc444 yc422_yc444_inst
(
  .pix_clk           (pxclk_i         ),
  .rst_n             (rst_ni          ),
  .cb_cr_first_en_i  (cb_cr_first_en_i),   //0:cb first; 1:cr first,  default:0
  .din_valid         (ycbcr422_de_i   ),  
  .hs_i              (ycbcr422_hs_i   ),
  .vs_i              (ycbcr422_vs_i   ),
  .ycbcr422          (ycbcr422_data_i ),   //{Y,C}£¬Ê±Ðò{Y1,Cb1},{Y2,Cr1},{Y3,Cb3},{Y4,Cr3},......
  .dout_valid        (yc444_de        ),
  .hs_o              (yc444_hs        ),
  .vs_o              (yc444_vs        ),
  .y                 (yc444_y         ),
  .cb                (yc444_cb        ),
  .cr                (yc444_cr        )
);

//===============================================================================
//yc444 to rgb
yc444_rgb yc444_rgb_inst
(
  .pix_clk     (pxclk_i   ),
  .rst_n       (rst_ni    ),
  .y           (yc444_y   ),
  .cb          (yc444_cb  ),
  .cr          (yc444_cr  ),
  .hs_i        (yc444_hs  ),
  .vs_i        (yc444_vs  ),
  .din_valid   (yc444_de  ),
  .dout_valid  (rgb_de_o  ),
  .hs_o        (rgb_hs_o  ),
  .vs_o        (rgb_vs_o  ),
  .r_o         (rgb_r_o   ),
  .g_o         (rgb_g_o   ),
  .b_o         (rgb_b_o   )
);

endmodule 





module yc422_yc444
(
  input             pix_clk           ,
  input             rst_n             ,
  input             cb_cr_first_en_i  ,   //0:cb first; 1:cr first,  default:0
  input             din_valid         ,  
  input             hs_i              ,
  input             vs_i              ,
  input      [15:0] ycbcr422          ,   //{Y,C}£¬Ê±Ðò{Y1,Cb1},{Y2,Cr1},{Y3,Cb3},{Y4,Cr3},......
  output            dout_valid        ,
  output            hs_o              ,
  output            vs_o              ,
  output reg [7:0]  y                 ,
  output reg [7:0]  cb                ,
  output reg [7:0]  cr                
);
 
//===============================================================  
reg          cbcr_en;
reg          ycbcr444_de;
reg  [23:0]  ycbcr444_data;
reg  [23:0]  ycbcr444_data_n1;

reg          cbcr_allian;
reg          ycbcr444_de_allian;
wire [23:0]  ycbcr444_data_allian;

reg          en;

reg hs_o_1 = 1'b0;
reg hs_o_2 = 1'b0;

reg vs_o_1 = 1'b0;
reg vs_o_2 = 1'b0;

//================================================================
//yc422 to yc444
always @( posedge pix_clk or negedge rst_n)
begin
    if (rst_n==1'b0)  
      begin
        cbcr_en        <= 1'b0;
        ycbcr444_de    <= 1'b0;
        ycbcr444_data  <= 24'h00_0000;
      end
    else 
      begin
        cbcr_en              <= (din_valid == 1'b1) ? (~cbcr_en) : 1'b0 ;
        ycbcr444_de          <= din_valid;
        ycbcr444_data[23:16] <= ycbcr422[15:8];
        ycbcr444_data[15:8]  <= (cbcr_en == 1'b0) ? ycbcr422[7:0] : ycbcr444_data[15:8];
        ycbcr444_data[7:0]   <= (cbcr_en == 1'b1) ? ycbcr422[7:0] : ycbcr444_data[7:0];
      end
end

assign  ycbcr444_data_allian[23:0] = {ycbcr444_data_n1[23:8],ycbcr444_data[7:0]};

always @( posedge pix_clk or negedge rst_n)
begin
    if (rst_n==1'b0)  
      begin
        cbcr_allian           <= 1'b0;
        ycbcr444_de_allian    <= 1'b0;
        ycbcr444_data_n1      <= 24'h00_0000;
      end
    else 
      begin
        cbcr_allian            <= cbcr_en;
        ycbcr444_de_allian     <= ycbcr444_de;
        ycbcr444_data_n1[23:0] <= ycbcr444_data[23:0];
      end
end

//extract y,cb,cr
always @( posedge pix_clk or negedge rst_n)
begin
    if (rst_n==1'b0)  
      begin
        en  <= 1'b0;
        y   <= 8'h00;
        cb  <= 8'h00;
        cr  <= 8'h00;
      end
    else 
      begin
        en  <=  ycbcr444_de_allian ;
        y   <= ((ycbcr444_de_allian==1'b1)) ? ycbcr444_data_allian[23:16] : 8'h10 ;
        cb  <= ((ycbcr444_de_allian==1'b1)) ? ((cb_cr_first_en_i==1'b0) ? ycbcr444_data_allian[15:8] : (ycbcr444_data_allian[7:0])): 8'h80 ;
        cr  <= ((ycbcr444_de_allian==1'b1)) ? ((cb_cr_first_en_i==1'b0) ? ycbcr444_data_allian[7:0] : (ycbcr444_data_allian[15:8])): 8'h80 ;
      end
end 

//-----------------------------------------------------------------------  
  always@(posedge pix_clk)
  begin 
    hs_o_1<=hs_i;
    hs_o_2<=hs_o_1;
  end 
  
  always@(posedge pix_clk)
  begin 
    vs_o_1<=vs_i;
    vs_o_2<=vs_o_1;
  end
  
  assign hs_o       = hs_o_2;
  assign vs_o       = vs_o_2;   
  assign dout_valid = en;
  
 endmodule
 
 
 
 
 
 module yc444_rgb
(
  input             pix_clk   ,
  input             rst_n     ,
  input      [7:0]  y         ,
  input      [7:0]  cb        ,
  input      [7:0]  cr        ,
  input             hs_i      ,
  input             vs_i      ,
  input             din_valid ,
  output reg        dout_valid,
  output            hs_o      ,
  output            vs_o      ,
  output reg [7:0]  r_o       ,
  output reg [7:0]  g_o       ,
  output reg [7:0]  b_o       
);

//==================================================================== 
reg         rgb_tmp_en;
reg [19:0]  r_minuend;
reg [19:0]  r_subtrahend;
reg [19:0]  g_minuend;
reg [19:0]  g_subtrahend;
reg [19:0]  b_minuend;
reg [19:0]  b_subtrahend;

reg         rgb_en_flag;
reg [19:0]  rgb_r_flag;
reg [19:0]  rgb_g_flag;
reg [19:0]  rgb_b_flag;

reg hs_o_1 = 1'b0/* synthesis syn_keep=1 */;
reg hs_o_2 = 1'b0;
reg hs_o_3 = 1'b0;

reg vs_o_1 = 1'b0;
reg vs_o_2 = 1'b0;
reg vs_o_3 = 1'b0;  

//====================================================================================
always @(posedge pix_clk) rgb_tmp_en <= din_valid; 

always @(posedge pix_clk) r_minuend    <= (y<<8) + ((cr<<8) + (cr<<7)) + ((cr<<3) + (cr<<1));
always @(posedge pix_clk) r_subtrahend <= 17'd50335;

always @(posedge pix_clk) g_minuend    <= (y<<8) + 17'd21165;
always @(posedge pix_clk) g_subtrahend <= ((cr<<6) + (cr<<5)) + ((cr<<4) + (cr<<2)+ (cr<<1)) + ((cb<<5) + (cb<<4) - cb);

always @(posedge pix_clk) b_minuend    <= (y<<8) + ((cb<<8) + (cb<<7)) + ((cb<<6) + (cb<<4)) + cb;
always @(posedge pix_clk) b_subtrahend <= 17'd59635;

always @( posedge pix_clk or negedge rst_n)
begin
    if (rst_n==1'b0)
      begin
        rgb_en_flag <=  1'b0;
        rgb_r_flag  <=  20'h0_0000;
        rgb_g_flag  <=  20'h0_0000;
        rgb_b_flag  <=  20'h0_0000;
      end
    else 
      begin
        rgb_en_flag <= rgb_tmp_en;
        rgb_r_flag  <= (rgb_tmp_en==1'b1) ? (r_minuend-r_subtrahend) : 20'h0_0000;
        rgb_g_flag  <= (rgb_tmp_en==1'b1) ? (g_minuend-g_subtrahend) : 20'h0_0000;
        rgb_b_flag  <= (rgb_tmp_en==1'b1) ? (b_minuend-b_subtrahend) : 20'h0_0000;
      end
end

//==============================================================
//overflow calibration
always @( posedge pix_clk or negedge rst_n)
begin
    if (rst_n==1'b0)
      begin
        dout_valid <=  1'b0;
        r_o        <=  8'h00;
        g_o        <=  8'h00;
        b_o        <=  8'h00;
      end
    else 
      begin
        dout_valid  <=  rgb_en_flag;
        r_o         <=  (rgb_r_flag[17:16] ==2'b00) ? (rgb_r_flag[15:8]) : ((rgb_r_flag[17:16] ==2'b01) ? (8'hff) :  (8'h00));
        g_o         <=  (rgb_g_flag[17:16] ==2'b00) ? (rgb_g_flag[15:8]) : ((rgb_g_flag[17:16] ==2'b01) ? (8'hff) :  (8'h00));
        b_o         <=  (rgb_b_flag[17:16] ==2'b00) ? (rgb_b_flag[15:8]) : ((rgb_b_flag[17:16] ==2'b01) ? (8'hff) :  (8'h00));
      end
end

//=======================================================  
  always@(posedge pix_clk)
  begin
    hs_o_1<=hs_i;
    hs_o_2<=hs_o_1;
    hs_o_3<=hs_o_2;
  end 
  
  always@(posedge pix_clk)
  begin
    vs_o_1<=vs_i;
    vs_o_2<=vs_o_1;
    vs_o_3<=vs_o_2;
  end
  
  assign hs_o = hs_o_3;
  assign vs_o = vs_o_3;
  
endmodule

