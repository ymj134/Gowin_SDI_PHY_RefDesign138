// ==============0ooo===================================================0ooo===========
// =  Copyright (C) 2014-2019 Gowin Semiconductor Technology Co.,Ltd.
// =                     All rights reserved.
// ====================================================================================
// 
//  __      __      __
//  \ \    /  \    / /   [File name   ] rx_data_align.v
//   \ \  / /\ \  / /    [Description ] 10bit word align
//    \ \/ /  \ \/ /     [Timestamp   ] Friday May 23 14:00:30 2019
//     \  /    \  /      [version     ] 1.0
//      \/      \/
//
// ==============0ooo===================================================0ooo===========
// Code Revision History :
// ----------------------------------------------------------------------------------
// Ver:    |  Author    | Mod. Date    | Changes Made:
// ----------------------------------------------------------------------------------
// V1.0    | Caojie     | 11/27/19     | Initial version 
// ----------------------------------------------------------------------------------
// ==============0ooo===================================================0ooo===========



module htol_cal
( 
    input          	I_rst_n         		,//low active
    input          	I_clk        	  		,
	input			I_h						,
	
	output [15:0] 	O_htol							

);


wire		h_rise					;
								
reg			h_d1					;
			
reg[15:0]	cnt						;

reg[15:0]	htol					;

assign	h_rise = I_h && (!h_d1)		;


always@(posedge I_clk or negedge I_rst_n )
begin
if(!I_rst_n)
	begin
	h_d1 <= 1'b0	;
	end
else
	begin
	h_d1 <= I_h		;	
	end
end



always@(posedge I_clk or negedge I_rst_n )
begin
if(!I_rst_n)
	begin
	cnt <= 16'd1			;
	end	
else	
	begin	
	if(h_rise)	
		begin	
		cnt <= 16'd1		;
		end
	else
		begin
		cnt <= cnt + 1'd1	;
		end
	end
end

always@(posedge I_clk or negedge I_rst_n )
begin
if(!I_rst_n)
	begin
	htol <= 16'd0		;
	end
else
	begin
	if(h_rise)
		begin
		htol <= cnt		;
		end
	else
		begin
		htol <= htol	;
		end
	end
end



assign 	O_htol = htol	;						


endmodule

