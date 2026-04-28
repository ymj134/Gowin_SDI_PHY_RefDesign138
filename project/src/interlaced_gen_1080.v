



module interlaced_gen_1080
( 
	input					I_rst_n					,//µÕ”––ß
	input	       			I_clk					,
    input      [15:0]  		I_h_total   			,//hor total time 
    input      [15:0]  		I_h_sync    			,//hor sync time
    input      [15:0]  		I_h_bporch  			,//hor back porch
    input      [15:0]  		I_h_res     			,//hor resolution
		
	output					O_vs					,	
	output					O_hs					,
	output					O_de					,
	output	[23:0]			O_data					,
	output	[15:0]			O_vs_cnt				,
	output  [15:0]          O_hs_cnt		
);		
		
		
wire      [11:0]  		h_total   					;//hor total time 
wire      [11:0]  		h_sync    					;//hor sync time
wire      [11:0]  		h_bporch  					;//hor back porch
wire      [11:0]  		h_res     					;//hor resolution
	
wire      [11:0]  		h_total_half   				;
			
assign h_total  		= I_h_total[11:0]  			; 	 	
assign h_sync    		= I_h_sync[11:0]    		;
assign h_bporch  		= I_h_bporch[11:0]  		;
assign h_res     		= I_h_res[11:0]     		;

assign h_total_half		= {1'b0,h_total[11:1]}		;



reg[11:0]					cnt		;	

always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	cnt <= 12'd0;
	end
else
	begin
	if(cnt < h_total - 1'd1)
		begin
		cnt <= cnt + 1'd1;
		end
	else
		begin
		cnt <= 12'd0;
		end	
	end
end



reg[10:0]	vs_cnt		;
reg[11:0]	hs_cnt		;



always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	vs_cnt <= 11'd1					;
	end
else
	begin
	if(cnt==12'd0)
		begin
		if(vs_cnt < 12'd1125)
			begin
			vs_cnt <= vs_cnt + 1'd1	;			
			end
		else
			begin
			vs_cnt <= 1'd1			;
			end
		end
	else
		begin
		vs_cnt <= vs_cnt			;
		end
	end
end

always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	hs_cnt <= 12'd0		;
	end
else
	begin
	hs_cnt <= cnt		;
	end
end








reg 				vs_d1  	;
reg 				hs_d1	;
reg					de_d1	;

reg 				vs_d2  	;
reg 				hs_d2	;

reg	[23:0]			data_d1	;

always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	vs_d1 <= 1'b0;
	end
else
	begin
	if(vs_cnt==11'd1 && hs_cnt==12'd0)
		begin
		vs_d1 <= 1'b1		;
		end
	else if(vs_cnt==11'd6 && hs_cnt==12'd0)
		begin
		vs_d1 <= 1'b0		;
		end
	else if(vs_cnt==11'd563 && hs_cnt==h_total_half)
		begin
		vs_d1 <= 1'b1		;
		end
	else if(vs_cnt==11'd568 && hs_cnt==h_total_half)
		begin
		vs_d1 <= 1'b0		;
		end				
	else
		begin
		vs_d1 <= vs_d1		;		
		end
	end
end




always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	hs_d1 <= 1'b0			;
	end
else
	begin
	if((hs_cnt>=12'd0) && (hs_cnt<=h_sync - 1'd1))
		begin
		hs_d1 <= 1'b1			; 
		end
	else
		begin
		hs_d1 <= 1'b0			; 
		end
	end
end


always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	de_d1 <= 1'b0			;
	end
else
	begin
	if((vs_cnt >= 11'd21) && (vs_cnt <= 11'd560) && (hs_cnt>=I_h_sync + I_h_bporch ) && (hs_cnt<=I_h_sync + I_h_bporch + I_h_res - 1'd1))
		begin
		de_d1 <= 1'b1			; 
		end
	else if((vs_cnt >= 11'd584) && (vs_cnt <= 11'd1123) && (hs_cnt>=I_h_sync + I_h_bporch ) && (hs_cnt<=I_h_sync + I_h_bporch + I_h_res - 1'd1))
		begin
		de_d1 <= 1'b1			; 
		end
	else
		begin
		de_d1 <= 1'b0			; 
		end
	end
end


always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	vs_d2 <= 1'b0	;
	end
else
	begin
	vs_d2 <= vs_d1	;
	end
end

always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	hs_d2 <= 1'b0	;
	end
else
	begin
	hs_d2 <= hs_d1	;
	end
end




wire 	vs_d1_rise	;
wire 	hs_d1_rise	;


assign vs_d1_rise = vs_d1 && (!vs_d2)	;
assign hs_d1_rise = hs_d1 && (!hs_d2)	;


reg  [9:0]  	dr_cnt_vs						;

always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	dr_cnt_vs<=10'd0;
else if(vs_d1_rise && hs_d1_rise) 	//vs24 falling edge
	dr_cnt_vs<=dr_cnt_vs+1'b1;
end 









always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	data_d1 <= 24'h0	;
	end
else
	begin
	if((vs_cnt >= 11'd21) && (vs_cnt <= 11'd560) && (hs_cnt>=I_h_sync + I_h_bporch ) && (hs_cnt<=I_h_sync + I_h_bporch + I_h_res - 1'd1))
		begin
		case({dr_cnt_vs[9:7]})
		3'd0:	begin
				data_d1 <= 24'h00_00_00			; 
				end					
		3'd1:	begin
				data_d1 <= 24'hff_ff_ff			; 		
				end
		3'd2:	begin
				data_d1 <= 24'h00_00_ff			; 		
				end
		3'd3:	begin
				data_d1 <= 24'h00_ff_00			; 			
				end
		3'd4:	begin
				data_d1 <= 24'hff_00_00			; 		
				end
		3'd5:	begin
				data_d1 <= 24'hff_ff_00			; 		
				end
		3'd6:	begin
				data_d1 <= 24'hff_00_ff			; 		
				end
		3'd7:	begin
				data_d1 <= 24'h00_ff_ff			; 		
				end					
		endcase		
		end
	else if((vs_cnt >= 11'd584) && (vs_cnt <= 11'd1123) && (hs_cnt>=I_h_sync + I_h_bporch ) && (hs_cnt<=I_h_sync + I_h_bporch + I_h_res - 1'd1))
		begin
		case({dr_cnt_vs[9:7]})
		3'd0:	begin
				data_d1 <= 24'h00_00_00			; 
				end					
		3'd1:	begin
				data_d1 <= 24'hff_ff_ff			; 		
				end
		3'd2:	begin
				data_d1 <= 24'h00_00_ff			; 		
				end
		3'd3:	begin
				data_d1 <= 24'h00_ff_00			; 			
				end
		3'd4:	begin
				data_d1 <= 24'hff_00_00			; 		
				end
		3'd5:	begin
				data_d1 <= 24'hff_ff_00			; 		
				end
		3'd6:	begin
				data_d1 <= 24'hff_00_ff			; 		
				end
		3'd7:	begin
				data_d1 <= 24'h00_ff_ff			; 		
				end					
		endcase	 
		end
	else
		begin
		data_d1 <= 24'h0				; 
		end	
	end
end


reg[10:0]	vs_cnt_d1		;
reg[11:0]	hs_cnt_d1		;



always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	vs_cnt_d1 <= 11'd0		;
	end
else
	begin
	vs_cnt_d1 <= vs_cnt		;
	end
end

always@(posedge I_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	hs_cnt_d1 <= 12'd0		;
	end
else
	begin
	hs_cnt_d1 <= hs_cnt		;
	end
end

assign	O_vs		= vs_d1		;	
assign	O_hs		= hs_d1		;
assign	O_de		= de_d1		;
assign	O_data		= data_d1	;
assign	O_vs_cnt	= vs_cnt_d1	;
assign  O_hs_cnt    = hs_cnt_d1	;
	

	
endmodule

