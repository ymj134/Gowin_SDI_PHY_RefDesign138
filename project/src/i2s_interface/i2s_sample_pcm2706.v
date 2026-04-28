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



module i2s_sample_pcm2706 
( 	
    input              		I_rst_n         		,//low active
	input					I_bclk					,
	input					I_lrck					,
	input					I_din					,


	output					O_de					,							
	output[31:0]			O_lr_data											



);

reg 		lrck											;
reg			lrck_d1											;
wire		lrck_fall_w			= 	(!lrck)	&&lrck_d1		;


wire		channel_start		=	lrck_fall_w				;
reg[5:0]	statue											;
reg[63:0]	data											;
reg			de												;
reg[31:0]	lr_data											;




always@(posedge I_bclk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	lrck 	<= 1'b0		;
	lrck_d1 <= 1'b0		;
	end
else
	begin
	lrck 	<= I_lrck	;
	lrck_d1 <= lrck		;
	end
end


always@(posedge I_bclk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	statue 	<= 6'd0	;
	data	<= 64'h0;
	end
else
	begin
	data	<=	{data[62:0],I_din}		;	
	if(channel_start)
		begin
		statue 	<= 	6'd1				;
		end
	else
		begin
		statue 	<= 	statue + 1'd1		;
		end	
	end
end


always@(posedge I_bclk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	de		<= 1'b0	;
	lr_data <= 32'h0;
	end
else
	begin
	if(channel_start)
		begin
		de		<= 1'b1	;
		lr_data <= {data[30:15],data[62:47]};
		end
	else
		begin
		de		<= 1'b0	;		
		lr_data <= lr_data;
		end
	end
end



assign O_de			= de		 	;
assign O_lr_data	= lr_data    	;










endmodule

