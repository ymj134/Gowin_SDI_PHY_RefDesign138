
module rgb_yc422
(  
  input         pix_clk   ,    
  input         rst_n     ,
  input         odd_even  , //default 0, 0:cb first; 1:cr first
  input  [15:0] vs_cnt_i  ,
  input  [15:0] hs_cnt_i  ,
  input         fld_i     ,
  input         hs_i      ,
  input         vs_i      ,
  input         din_valid ,      
  input  [7:0]  r_in      ,       
  input  [7:0]  g_in      ,       
  input  [7:0]  b_in      , 
  output [15:0] vs_cnt_o  ,
  output [15:0] hs_cnt_o  ,
  output        dout_valid,  
  output        fld_o     ,
  output        hs_o      ,
  output        vs_o      ,
  output [15:0] ycbcr422   //{Y,C} //{Y1,Cb1},{Y2,Cr1},{Y3,Cb3},{Y4,Cr3},......
);

reg [4:0] fld_dn;

reg [15:0] vs_cnt_d1;
reg [15:0] vs_cnt_d2;
reg [15:0] vs_cnt_d3;
reg [15:0] vs_cnt_d4;
reg [15:0] vs_cnt_d5;

reg [15:0] hs_cnt_d1;
reg [15:0] hs_cnt_d2;
reg [15:0] hs_cnt_d3;
reg [15:0] hs_cnt_d4;
reg [15:0] hs_cnt_d5;

//===================================================  
  wire        dout_valid_ycbcr444;
  wire        hs_o_ycbcr444;
  wire        vs_o_ycbcr444;
  wire [23:0] ycbcr444_out;

//===================================================    
  rgb_yc444  rgb_yc444_inst
  (
    .pix_clk      (pix_clk            ),
    .rst_n        (rst_n              ),
    .r_in         (r_in               ),
    .b_in         (b_in               ),
    .g_in         (g_in               ),
    .din_valid    (din_valid          ),
    .hs_i         (hs_i               ),
    .vs_i         (vs_i               ),
    .dout_valid   (dout_valid_ycbcr444),
    .hs_o         (hs_o_ycbcr444      ),
    .vs_o         (vs_o_ycbcr444      ),
    .ycbcr444_out (ycbcr444_out       )
  );
  
  yc444_yc422 yc444_yc422_inst
  (
    .pix_clk    (pix_clk            ), 
    .rst_n      (rst_n              ),  
    .odd_even   (odd_even           ), 
    .ycbcr444   (ycbcr444_out       ),
    .hs_i       (hs_o_ycbcr444      ),
    .vs_i       (vs_o_ycbcr444      ),
    .din_valid  (dout_valid_ycbcr444),
    .dout_valid (dout_valid         ),
    .hs_o       (hs_o               ),
    .vs_o       (vs_o               ),
    .ycbcr422   (ycbcr422           )
  );
  
//==============================================
always@(posedge pix_clk or negedge rst_n) 
begin
	if(!rst_n)
		fld_dn <= 5'd0;
	else
		fld_dn <= {fld_dn[3:0],fld_i};
end

assign fld_o = fld_dn[4];

//==============================================
always@(posedge pix_clk or negedge rst_n) 
begin
	if(!rst_n)
		begin
			vs_cnt_d1 <= 16'd0;
			vs_cnt_d2 <= 16'd0;
			vs_cnt_d3 <= 16'd0;
			vs_cnt_d4 <= 16'd0;
			vs_cnt_d5 <= 16'd0;
		end
	else
		begin
			vs_cnt_d1 <= vs_cnt_i ;
			vs_cnt_d2 <= vs_cnt_d1;
			vs_cnt_d3 <= vs_cnt_d2;
			vs_cnt_d4 <= vs_cnt_d3;
			vs_cnt_d5 <= vs_cnt_d4;
		end
end

assign vs_cnt_o = vs_cnt_d5;

//==============================================
always@(posedge pix_clk or negedge rst_n) 
begin
	if(!rst_n)
		begin
			hs_cnt_d1 <= 16'd0;
			hs_cnt_d2 <= 16'd0;
			hs_cnt_d3 <= 16'd0;
			hs_cnt_d4 <= 16'd0;
			hs_cnt_d5 <= 16'd0;
		end
	else
		begin
			hs_cnt_d1 <= hs_cnt_i ;
			hs_cnt_d2 <= hs_cnt_d1;
			hs_cnt_d3 <= hs_cnt_d2;
			hs_cnt_d4 <= hs_cnt_d3;
			hs_cnt_d5 <= hs_cnt_d4;
		end
end

assign hs_cnt_o = hs_cnt_d5;
  
endmodule



module rgb_yc444
(
  input             pix_clk     ,
  input             rst_n       ,
  input      [7:0]  r_in        ,
  input      [7:0]  g_in        ,
  input      [7:0]  b_in        ,
  input             hs_i        ,
  input             vs_i        ,
  input             din_valid   ,
  output            dout_valid  ,
  output            hs_o        ,
  output            vs_o        ,
  output reg [23:0] ycbcr444_out  //{Y,Cb,Cr}
);

//==================================================================== 
  wire [15:0] y_r_tmp ;
  wire [15:0] y_g_tmp ;
  wire [15:0] y_b_tmp ;
  wire [15:0] cb_b_tmp;
  wire [15:0] cb_g_tmp;
  wire [15:0] cb_r_tmp;
  wire [15:0] cr_r_tmp;
  wire [15:0] cr_g_tmp;
  wire [15:0] cr_b_tmp;
  
  reg [15:0]  y_r_reg  = 16'd0;
  reg [15:0]  y_g_reg  = 16'd0;
  reg [15:0]  y_b_reg  = 16'd0;
  reg [15:0]  cb_b_reg = 16'd0;
  reg [15:0]  cb_g_reg = 16'd0;
  reg [15:0]  cb_r_reg = 16'd0;
  reg [15:0]  cr_r_reg = 16'd0;
  reg [15:0]  cr_g_reg = 16'd0;
  reg [15:0]  cr_b_reg = 16'd0;
  
  wire [9:0]  Y_tmp ;
  wire [9:0]  Cb_tmp;
  wire [9:0]  Cr_tmp;
  
  reg dout_valid1 = 1'b0;
  reg dout_valid2 = 1'b0;
  reg dout_valid3 = 1'b0;
  
  reg hs_o_1 = 1'b0;
  reg hs_o_2 = 1'b0;
  reg hs_o_3 = 1'b0;
  
  reg vs_o_1 = 1'b0;
  reg vs_o_2 = 1'b0;
  reg vs_o_3 = 1'b0;  
  
  reg  [7:0]Y_node;
  reg  [7:0]Cb_node;
  reg  [7:0]Cr_node;

//====================================================================================
    
  assign  y_r_tmp = (r_in<<6) - (r_in<<3) - (r_in<<1);
  assign  y_g_tmp = (g_in<<8) - (g_in<<6) - (g_in<<3) - g_in;
  assign  y_b_tmp = (b_in<<4) + (b_in<<1);
  
  assign cb_r_tmp = (r_in<<5) - (r_in<<1);
  assign cb_g_tmp = (g_in<<6) + (g_in<<5) + (g_in<<2)  + g_in;
  assign cb_b_tmp = (b_in<<7) + (b_in<<1) + b_in;
  
  assign cr_r_tmp = (r_in<<7) + (r_in<<1) + r_in;
  assign cr_g_tmp = (g_in<<7) - (g_in<<3) - g_in;
  assign cr_b_tmp = (b_in<<3) + (b_in<<2);
  
  always@(posedge pix_clk)
  begin
    y_r_reg  <= y_r_tmp ;
    y_g_reg  <= y_g_tmp ;
    y_b_reg  <= y_b_tmp ;
    cb_b_reg <= cb_b_tmp;
    cb_g_reg <= cb_g_tmp;
    cb_r_reg <= cb_r_tmp;
    cr_r_reg <= cr_r_tmp;
    cr_g_reg <= cr_g_tmp;
    cr_b_reg <= cr_b_tmp;
  end

//  -------------------------------------
  assign Y_tmp = (y_r_reg +y_g_reg +y_b_reg+8'd128 )>>8;
  assign Cb_tmp= (cb_b_reg-cb_g_reg-cb_r_reg+8'd128+ 32768)>>8;
  assign Cr_tmp= (cr_r_reg-cr_g_reg-cr_b_reg+8'd128+ 32768)>>8;

//===========================================================
//overflow control
  always@(posedge pix_clk or negedge rst_n)
  begin 
    if(!rst_n)
      Y_node<=8'b0;
    else if(Y_tmp[9:8]==2'b00)
      Y_node<=Y_tmp[7:0];
    else if(Y_tmp[9:8]==2'b01)
      Y_node<=8'hff;
    else
      Y_node<=8'h00;
  end
  
  always@(posedge pix_clk or negedge rst_n)
  begin 
    if(!rst_n)
      Cb_node<=8'b0;
    else if(Cb_tmp[9:8]==2'b00)
      Cb_node<=Cb_tmp[7:0];
    else if(Cb_tmp[9:8]==2'b01)
      Cb_node<=8'hff;
    else
      Cb_node<=8'h00;	
  end
    
  always@(posedge pix_clk or negedge rst_n)
  begin
    if(!rst_n)     
      Cr_node<=8'b0;
    else if(Cr_tmp[9:8]==2'b00)
      Cr_node<=Cr_tmp[7:0];
    else if(Cr_tmp[9:8]==2'b01)
      Cr_node<=8'hff;
    else
      Cr_node<=8'h00;
  end
    
  always@(posedge pix_clk or negedge rst_n)
  begin
    if(!rst_n) 
      ycbcr444_out<=24'b0;
    else 
      ycbcr444_out<={Y_node,Cb_node,Cr_node}; 
  end

//-----------------------------------------------------  
  always@(posedge pix_clk)
  begin
    dout_valid1<=din_valid;
    dout_valid2<=dout_valid1;
    dout_valid3<=dout_valid2;
  end
  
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
  
  assign dout_valid = dout_valid3;
  assign hs_o       = hs_o_3;
  assign vs_o       = vs_o_3;
  
endmodule




module yc444_yc422
(
  input             pix_clk   ,
  input             rst_n     ,
  input             odd_even  , //default 0, 0:cb first; 1:cr first
  input             din_valid ,  
  input             hs_i      ,
  input             vs_i      ,
  input      [23:0] ycbcr444  , //{Y,Cb,Cr}
  output            dout_valid,
  output            hs_o      ,
  output            vs_o      ,
  output reg [15:0] ycbcr422    //{Y,C}，时序{Y1,Cb1},{Y2,Cr1},{Y3,Cb3},{Y4,Cr3},...... 
);
 
//===============================================================  
  wire [10:0] cb_tmp;
  wire [10:0] cr_tmp;
  
  reg [23:0] ycbcr444_node0 = 24'd0;
  reg [23:0] ycbcr444_node1 = 24'd0;
  reg [23:0] ycbcr444_node2 = 24'd0;
  
  reg dout_valid1 = 1'b0;
  reg dout_valid2 = 1'b0;
  
  reg hs_o_1 = 1'b0;
  reg hs_o_2 = 1'b0;
  
  reg vs_o_1 = 1'b0;
  reg vs_o_2 = 1'b0;
    
  reg count;

//================================================================
  always@(posedge pix_clk or negedge rst_n)
  begin
    if(!rst_n)
      count<= odd_even;//default 0
    else if(dout_valid1)
      count<= count+1'b1;
    else if(!hs_o_2 & hs_o_1) //hs_i rising edge
      count<= odd_even;
    else
      count<= count;
  end  

  always@(posedge pix_clk) 
  begin
    if(din_valid)
      begin
        ycbcr444_node0<=ycbcr444;
        ycbcr444_node1<=ycbcr444_node0;
        ycbcr444_node2<=ycbcr444_node1;
      end
    else
      begin
        ycbcr444_node0<=ycbcr444_node0;
        ycbcr444_node1<=ycbcr444_node1;
        ycbcr444_node2<=ycbcr444_node2;
      end
  end

//---------------------------------------------------------------------------------------
  assign cb_tmp = (ycbcr444[15:8] + ycbcr444_node0[15:8])>>1;
  assign cr_tmp = (ycbcr444_node0[7:0] + ycbcr444_node1[7:0])>>1;

//=================================================================================
  always@(posedge pix_clk or negedge rst_n)
  begin
    if(!rst_n)
      ycbcr422<= 16'd0;
    else if(dout_valid1 & ~count)
      ycbcr422<= {ycbcr444_node0[23:16],cb_tmp[7:0]};
    else if(dout_valid1 & count)
      ycbcr422<= {ycbcr444_node0[23:16],cr_tmp[7:0]};
    else
      ycbcr422<= 16'd0;
  end 

//-----------------------------------------------------------------------  
  always@(posedge pix_clk)
  begin
    dout_valid1<=din_valid; 
    dout_valid2<=dout_valid1;                  
  end
  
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
  assign dout_valid = dout_valid2;
  
 endmodule