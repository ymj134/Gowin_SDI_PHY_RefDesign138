// ==============0ooo===================================================0ooo===========
// =  Copyright (C) 2014-2019 Gowin Semiconductor Technology Co.,Ltd.
// =                     All rights reserved.
// ====================================================================================
// 
//  __      __      __
//  \ \    /  \    / /   [File name   ] rx_hd_data_extract.v
//   \ \  / /\ \  / /    [Description ] Ancillary data extract
//    \ \/ /  \ \/ /     [Timestamp   ] Friday May 23 14:00:30 2019
//     \  /    \  /      [version     ] 1.0
//      \/      \/
//
// ==============0ooo===================================================0ooo===========
// Code Revision History :
// ----------------------------------------------------------------------------------
// Ver:    |  Author    | Mod. Date    | Changes Made:
// ----------------------------------------------------------------------------------
// V1.0    | Caojie     | 01/13/20     | Initial version 
// ----------------------------------------------------------------------------------
// ==============0ooo===================================================0ooo===========



module i2s_output_pcm5102 
( 	
    input              		I_rst_n         		,//low active
	input					I_ref_clk_div4			,
	output					O_gen_de				,
	input					I_de					,
	input[47:0]				I_din					,



	output					O_bclk					,							
	output					O_lrck					,						
	output					O_dout						


);

reg[5:0] 	gen_cnt	;
reg 		gen_de	;


always@(posedge I_ref_clk_div4 or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	gen_cnt <= 6'd0				;
	gen_de  <= 1'b0				;
	end
else
	begin
	gen_cnt <= gen_cnt + 1'd1	;
	if(gen_cnt==6'd0)
		begin
		gen_de  <= 1'b1			;
		end
	else
		begin
		gen_de  <= 1'b0			;
		end
	end
end



assign O_gen_de = gen_de		;

reg[5:0]	status			;
reg[63:0]  	i2s_lr			;		//左右声道
reg[63:0]	i2s_data		;		//把32位左右声道扩展成 i2s格式	64bit

always@(posedge I_ref_clk_div4 or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	status   <= 6'd0	;
	i2s_lr	 <= 64'h0	;
	i2s_data <= 64'h0	;	
	end
else
	begin
	if(I_de)
		begin
		status   		<= 6'd0					;
		i2s_lr[31:0]	<= 32'h0000_0000		;	//左声道
		i2s_data[31:0] 	<= {
							7'd0				,
							I_din[00]			,
							I_din[01]			,
							I_din[02]			,
							I_din[03]			,
							I_din[04]			,
							I_din[05]			,
							I_din[06]			,
							I_din[07]			,
							I_din[08]			,
							I_din[09]			,
							I_din[10]			,
							I_din[11]			,
							I_din[12]			,
							I_din[13]			,
							I_din[14]			,
							I_din[15]			,
							I_din[16]			,
							I_din[17]			,
							I_din[18]			,
							I_din[19]			,
							I_din[20]			,
							I_din[21]			,
							I_din[22]			,
							I_din[23]			,						
							1'b0			}	;
							

		i2s_lr[63:32]	<= 32'hffff_ffff		;	//右声道
		i2s_data[63:32] <= {
							7'd0				,
							I_din[00 + 24]		,
							I_din[01 + 24]		,
							I_din[02 + 24]		,
							I_din[03 + 24]		,
							I_din[04 + 24]		,
							I_din[05 + 24]		,
							I_din[06 + 24]		,
							I_din[07 + 24]		,
							I_din[08 + 24]		,
							I_din[09 + 24]		,
							I_din[10 + 24]		,
							I_din[11 + 24]		,
							I_din[12 + 24]		,
							I_din[13 + 24]		,
							I_din[14 + 24]		,
							I_din[15 + 24]		,
							I_din[16 + 24]		,
							I_din[17 + 24]		,
							I_din[18 + 24]		,
							I_din[19 + 24]		,
							I_din[20 + 24]		,
							I_din[21 + 24]		,
							I_din[22 + 24]		,
							I_din[23 + 24]		,
							1'b0					}	;		
		end
	else
		begin
		status	 <= status + 6'd1	;
		i2s_lr	 <= i2s_lr	 		;
		i2s_data <= i2s_data 		;		
		end	
	end
end




reg[1:0] i2s_data_ddr_change;	


always@(posedge I_ref_clk_div4 or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	i2s_data_ddr_change <= 2'b00;
	end
else
	begin
	i2s_data_ddr_change[1] <= i2s_lr	[status]	;
	i2s_data_ddr_change[0] <= i2s_data	[status]    ;
	end
end





wire	i2s_ddr_bclk	;
wire	i2s_ddr_lr		;	
wire	i2s_ddr_dout	;	

ODDR ODDR_bclk_inst
(
	.CLK	(I_ref_clk_div4					),
	
	.D0		(1'b0							),
	.D1		(1'b1							),
										
	.Q0		(i2s_ddr_bclk					),
	
	.TX		(1'b0							),	
	.Q1		(								)
);

defparam ODDR_bclk_inst.TXCLK_POL=1'b0;


ODDR ODDR_lr_inst
(
	.CLK	(I_ref_clk_div4					),
	
	.D0		(i2s_data_ddr_change[1]			),
	.D1		(i2s_data_ddr_change[1]			),
										
	.Q0		(i2s_ddr_lr						),
	
	.TX		(1'b0			),	
	.Q1		(								)
);


defparam ODDR_lr_inst.TXCLK_POL=1'b0;


ODDR ODDR_dout_inst
(
	.CLK	(I_ref_clk_div4					),
	
	.D0		(i2s_data_ddr_change[0]			),
	.D1		(i2s_data_ddr_change[0]			),
										
	.Q0		(i2s_ddr_dout					),
	
	.TX		(1'b0							),	
	.Q1		(								)
);


defparam ODDR_dout_inst.TXCLK_POL=1'b0;






assign	O_bclk		= i2s_ddr_bclk		;							
assign	O_lrck		= i2s_ddr_lr		;						
assign	O_dout		= i2s_ddr_dout		;	



endmodule

