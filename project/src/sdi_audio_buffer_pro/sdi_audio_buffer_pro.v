
module sdi_audio_buffer_pro #
(			
	parameter DATA_WIDE 		= 8		
)
(
	input           							I_rst_n        	,
	input           							I_wr_clk      	,
	input										I_de			, 	
	input [DATA_WIDE - 1:0]  					I_data     		,

	input           							I_rd_clk      	,
	input										I_rd_en			,
	output										O_de			,
	output[DATA_WIDE - 1:0]    					O_data     		

);




reg							de_d1						/* synthesis syn_keep=1 */;
reg [DATA_WIDE - 1:0]		data_d1     				/* synthesis syn_keep=1 */;

reg							wr_en						/* synthesis syn_keep=1 */;
reg [DATA_WIDE - 1:0]		wr_data						/* synthesis syn_keep=1 */;
				
wire						full						;
							





wire						empty						;
					
				
wire [DATA_WIDE - 1:0]    	rd_data 					;


always@(posedge I_wr_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	de_d1	<= 1'b0					;
	data_d1 <= {DATA_WIDE{1'b0}}	;
	end
else
	begin
	de_d1	<= I_de					;
	data_d1 <= I_data  				;
	end
end





always@(posedge I_wr_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	wr_en 	<= 1'b0					;
	wr_data <= {DATA_WIDE{1'b0}}	;
	end
else
	begin
	wr_en 	<= de_d1				;
	wr_data <= data_d1 				;
	end
end











reg							rd_d1			;
reg							rd_d2			;
reg							rd_d3			;
reg							rd_d4			;


reg [DATA_WIDE - 1:0]    	rd_data_d1 		;


always@(posedge I_rd_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	rd_d1 <= 1'b0			;
	rd_d2 <= 1'b0			;
	rd_d3 <= 1'b0			;
	rd_d4 <= 1'b0			;
	end
else
	begin
	rd_d1 <= I_rd_en		;
	rd_d2 <= rd_d1			;
	rd_d3 <= rd_d2			;		
	rd_d4 <= rd_d3			;	
	end
end

sdi_audio_buffer_fifo sdi_audio_buffer_fifo_inst
(
	.Reset	(!I_rst_n				), 	//input Reset
						
	.WrClk	(I_wr_clk				), 	//input WrClk
	.WrEn	(wr_en					), 	//input WrEn	
	.Data	(wr_data				), 	//input [95:0] Data
	.Full	(full					), 	//output Full
			
	.RdClk	(I_rd_clk				), 	//input RdClk
	.RdEn	(rd_d1					), 	//input RdEn	

	.Q		(rd_data				), 	//output [95:0] Q
	.Empty	(empty					) 	//output Empty

);


always@(posedge I_rd_clk or negedge I_rst_n)
begin
if(!I_rst_n)
	begin
	rd_data_d1 <= {DATA_WIDE{1'b0}}	;
	end
else
	begin
	rd_data_d1 <= rd_data			;	
	end
end






assign  O_de	    			= rd_d4	   			;
assign  O_data     		 	    = rd_data_d1		;


 





endmodule







