//---------------------------------------------------------------------
// File name  : tb.v
// Module name: tb
// Created by : 
// ---------------------------------------------------------------------
// Release history
// ----------------------------------------------------------------------------------
// Ver:    |  Author    | Mod. Date    | Changes Made:
// ----------------------------------------------------------------------------------
// V1.0    | Caojie     | 08/17/23     | Initial version 
// ----------------------------------------------------------------------------------

`timescale 1ns / 1ps

//	`define		SDI_TX_3G_LEVEL_A_1080P60				//默认1080P60	
//	`define		SDI_TX_3G_LEVEL_A_1080P50

//	`define		SDI_TX_3G_LEVEL_B_DL_1080P60			//默认1080P60
//	`define		SDI_TX_3G_LEVEL_B_DL_1080P50	

	`define  	SDI_TX_HD_720P60
// 	`define    	SDI_TX_HD_720P50
//	`define		SDI_TX_HD_1080P30
//	`define		SDI_TX_HD_1080P25
//	`define		SDI_TX_HD_1080P24

module tb();

//========================================================
`ifdef SDI_TX_3G_LEVEL_A_1080P60	
	parameter BMP_OUTPUTED_WIDTH	   	= 1920							;
	parameter BMP_OUTPUTED_HEIGHT	   	= 1080							;
	parameter BMP_OUTPUTED_NAME		   	= "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   	= 16'd2							;
	parameter PCS_CLK_PERIOD	       	= 6.734							; //unit: ns  1000/148.5MHz=6.734ns
	
	wire  [1:0]  	I_level  			= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
					
	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080					;
	wire [2:0]  	I_ver_fre   		= 3'd0    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b0    					;//0:M=1，1:M=1.001	
	wire        	I_pixbit    		= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  		= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   		= 16'd2200					;//hor total time 
	wire [15:0] 	I_h_sync    		= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  		= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     		= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   		= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    		= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  		= 16'd36  					;//ver back porch  
	wire [15:0] 	I_v_res     		= 16'd1080					;//ver resolution
`endif			
			
`ifdef SDI_TX_3G_LEVEL_A_1080P50	
	parameter BMP_OUTPUTED_WIDTH	   	= 1920							;
	parameter BMP_OUTPUTED_HEIGHT	   	= 1080							;
	parameter BMP_OUTPUTED_NAME		   	= "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   	= 16'd2							;
	parameter PCS_CLK_PERIOD	       	= 6.734							; //unit: ns  1000/148.5MHz=6.734ns
	
	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
									
	wire [2:0]  I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] I_hres      			= 16'd1920					;
	wire [15:0] I_vres      			= 16'd1080					;
	wire [2:0]  I_ver_fre   			= 3'd1    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        I_interlace_trans 		= 1'b1    					;//0:interlaced，1:progressive	
	wire        I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire        I_color     			= 1'b0    					;//0:YC，1:RGB
	wire        I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire        I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] I_h_total   			= 16'd2640					;//hor total time 
	wire [15:0] I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] I_v_bporch  			= 16'd36  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution 
`endif



`ifdef SDI_TX_3G_LEVEL_B_DL_1080P60	
	parameter BMP_OUTPUTED_WIDTH	   	= 1920							;
	parameter BMP_OUTPUTED_HEIGHT	   	= 1080							;
	parameter BMP_OUTPUTED_NAME		   	= "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   	= 16'd2							;
	parameter PCS_CLK_PERIOD	       	= 6.734							; //unit: ns  1000/148.5MHz=6.734ns
	
	wire  [1:0]  	I_level  			= 2'b10   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
					
	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080					;
	wire [2:0]  	I_ver_fre   		= 3'd0    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b0    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b0    					;//0:M=1，1:M=1.001
	wire        	I_pixbit    		= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  		= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   		= 16'd2200					;//hor total time 
	wire [15:0] 	I_h_sync    		= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  		= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     		= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   		= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    		= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  		= 16'd36  					;//ver back porch  
	wire [15:0] 	I_v_res     		= 16'd1080					;//ver resolution
`endif			
			
`ifdef SDI_TX_3G_LEVEL_B_DL_1080P50	
	parameter BMP_OUTPUTED_WIDTH	   	= 1920							;
	parameter BMP_OUTPUTED_HEIGHT	   	= 1080							;
	parameter BMP_OUTPUTED_NAME		   	= "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   	= 16'd2							;
	parameter PCS_CLK_PERIOD	       	= 6.734							; //unit: ns  1000/148.5MHz=6.734ns
	
	wire  [1:0]  I_level  				= 2'b10   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
									
	wire [2:0]  I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] I_hres      			= 16'd1920					;
	wire [15:0] I_vres      			= 16'd1080					;
	wire [2:0]  I_ver_fre   			= 3'd1    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive	
	wire        I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire        I_color     			= 1'b0    					;//0:YC，1:RGB
	wire        I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire        I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] I_h_total   			= 16'd2640					;//hor total time 
    wire [15:0] I_h_sync    			= 16'd44  					;//hor sync time
    wire [15:0] I_h_bporch  			= 16'd148 					;//hor back porch
    wire [15:0] I_h_res     			= 16'd1920					;//hor resolution
    wire [15:0] I_v_total   			= 16'd1125					;//ver total time 
    wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
    wire [15:0] I_v_bporch  			= 16'd36  					;//ver back porch  
    wire [15:0] I_v_res     			= 16'd1080					;//ver resolution 
`endif











`ifdef SDI_TX_HD_720P60
	parameter BMP_OUTPUTED_WIDTH	   = 1280							;
	parameter BMP_OUTPUTED_HEIGHT	   = 720							;
	parameter BMP_OUTPUTED_NAME		   = "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   = 16'd2							;
	parameter PCS_CLK_PERIOD	       = 13.468							; //unit: ns  1000/74.25MHz=13.468ns
			
	wire  [1:0]  	I_level  				= 2'b00   				;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      			= 3'd1    				;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      			= 16'd1280				;
	wire [15:0] 	I_vres      			= 16'd720 				;
	wire [2:0]  	I_ver_fre   			= 3'd0    				;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 		= 1'b1    				;//0:interlaced，1:progressive		
	wire        	I_interlace 			= 1'b1    				;//0:interlaced，1:progressive
	wire        	I_color     			= 1'b0    				;//0:YC，1:RGB
	wire        	I_mfactor   			= 1'b0    				;//0:M=1，1:M=1.001
	wire        	I_pixbit    			= 1'b0    				;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  			= 2'b00   				;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
										
	wire [15:0] 	I_h_total   			= 16'd1650				;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd40  				;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd220 				;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1280				;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd750 				;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   				;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd20  				;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd720 				;//ver resolution 	
`endif			
			
`ifdef SDI_TX_HD_720P50	
	parameter BMP_OUTPUTED_WIDTH	   	= 1280							;
	parameter BMP_OUTPUTED_HEIGHT	   	= 720							;
	parameter BMP_OUTPUTED_NAME		   	= "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   	= 16'd2							;
	parameter PCS_CLK_PERIOD	       	= 13.468						; //unit: ns  1000/74.25MHz=13.468ns
		
	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] I_hres      			= 16'd1280					;
	wire [15:0] I_vres      			= 16'd720 					;
	wire [2:0]  I_ver_fre   			= 3'd1    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        I_interlace_trans 		= 1'b1    					;//0:interlaced，1:progressive		
	wire        I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire        I_color     			= 1'b0    					;//0:YC，1:RGB
	wire        I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire        I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
												
	wire [15:0] I_h_total   			= 16'd1980					;//hor total time 
	wire [15:0] I_h_sync    			= 16'd40  					;//hor sync time
	wire [15:0] I_h_bporch  			= 16'd220 					;//hor back porch
	wire [15:0] I_h_res     			= 16'd1280					;//hor resolution
	wire [15:0] I_v_total   			= 16'd750 					;//ver total time 
	wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] I_v_bporch  			= 16'd20  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd720 					;//ver resolution 
`endif			
			
`ifdef SDI_TX_HD_1080P30		
	parameter BMP_OUTPUTED_WIDTH	   	= 1920							;
	parameter BMP_OUTPUTED_HEIGHT	   	= 1080							;
	parameter BMP_OUTPUTED_NAME		   	= "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   	= 16'd2							;
	parameter PCS_CLK_PERIOD	       	= 13.468						; //unit: ns  1000/74.25MHz=13.468ns
	
	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire  [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] I_hres      			= 16'd1920					;
	wire  [15:0] I_vres      			= 16'd1080					;
	wire  [2:0]  I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         I_interlace_trans 		= 1'b1    					;//0:interlaced，1:progressive		
	wire         I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire         I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] I_h_total   			= 16'd2200					;//hor total time 
	wire [15:0] I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] I_v_bporch  			= 16'd36  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution	
`endif			
			
`ifdef SDI_TX_HD_1080P25			
	parameter BMP_OUTPUTED_WIDTH	   	= 1920							;
	parameter BMP_OUTPUTED_HEIGHT	   	= 1080							;
	parameter BMP_OUTPUTED_NAME		   	= "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   	= 16'd2							;
	parameter PCS_CLK_PERIOD	       	= 13.468						; //unit: ns  1000/74.25MHz=13.468ns
	
	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] I_hres      			= 16'd1920					;
	wire [15:0] I_vres      			= 16'd1080					;
	wire [2:0]  I_ver_fre   			= 3'd3    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        I_interlace_trans 		= 1'b1    					;//0:interlaced，1:progressive	
	wire        I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire        I_color     			= 1'b0    					;//0:YC，1:RGB
	wire        I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001	
	wire        I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] I_h_total   			= 16'd2640					;//hor total time 
	wire [15:0] I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] I_v_bporch  			= 16'd36  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution  
`endif			
			
`ifdef SDI_TX_HD_1080P24
	parameter BMP_OUTPUTED_WIDTH	   	= 1920							;
	parameter BMP_OUTPUTED_HEIGHT	   	= 1080							;
	parameter BMP_OUTPUTED_NAME		   	= "../../tb/pic/out0_001.bmp"	;
	parameter BMP_OUTPUTED_NUMBER	   	= 16'd2							;
	parameter PCS_CLK_PERIOD	       	= 13.468						; //unit: ns  1000/74.25MHz=13.468ns
			
	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] I_hres      			= 16'd1920					;
	wire [15:0] I_vres      			= 16'd1080					;
	wire [2:0]  I_ver_fre   			= 3'd4    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        I_interlace_trans 		= 1'b1    					;//0:interlaced，1:progressive	
	wire        I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire        I_color     			= 1'b0    					;//0:YC，1:RGB
	wire        I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire        I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] I_h_total   			= 16'd2750					;//hor total time 
	wire [15:0] I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] I_v_bporch  			= 16'd36  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution 
`endif			
			

								   


parameter DRP_CLK_PERIOD	       = 20.0; //unit: ns  1000/50MHz=20ns

//=======================================================
reg 			sdi_phy_tx_clk					;
wire 			sdi_phy_rx_clk					;


wire        	pixel_clock						;
reg        		sdi_phy_drp_clk					;

reg  			rst_n1							;

//-------------
//driver
wire [15:0] 	dr_vs_cnt						;
wire [15:0] 	dr_hs_cnt						;
wire        	dr_vs							; 
wire        	dr_hs							; 
wire        	dr_de							; 
wire [7:0]  	dr_r0							; 
wire [7:0]  	dr_g0							;
wire [7:0]  	dr_b0							;
				
reg         	dr_vs_r							;
reg  [9:0]  	dr_cnt_vs						;

//----------------------
wire [15:0] 	vs_cnt_yc						;
wire [15:0] 	hs_cnt_yc						;
wire        	fld_yc							;
wire        	vs_yc							;  
wire        	hs_yc							;  
wire        	de_yc							;
wire [15:0] 	data_yc							;

//---------------------
wire        	sdi_tx_fld						;
wire        	sdi_tx_vs						;  
wire        	sdi_tx_hs						;  
wire        	sdi_tx_de						;
wire [19:0] 	sdi_tx_data						;

wire		    sdi_tx_audio_g1_de				;
wire [95:0]  	sdi_tx_audio_g1_data        	;
wire			sdi_tx_audio_req				;

//--------------
wire[79:0]		sdi_encoder_data				;
wire[87:0]		sdi_decoder_data				;

//-------------
wire			sdi_rx_locked					;
wire[1:0]		sdi_rx_level					;

wire        	sdi_rx_clk				;
wire [15:0] 	sdi_rx_hres				;
wire [15:0] 	sdi_rx_vres             ;
wire [15:0] 	sdi_rx_hcnt 			;
wire [15:0] 	sdi_rx_vcnt 			;
wire        	sdi_rx_fld				;
wire        	sdi_rx_vs				;  
wire        	sdi_rx_hs				;  
wire        	sdi_rx_de				;
wire [19:0] 	sdi_rx_data				;
wire		    sdi_rx_g1_de			;
wire [95:0]  	sdi_rx_g1_data    		;	

wire        	sdi_rx_final_clk				;
wire [15:0]     sdi_rx_final_hcnt				; 
wire [15:0]     sdi_rx_final_vcnt				;   	
wire        	sdi_rx_final_vs					;  
wire        	sdi_rx_final_hs					;  
wire        	sdi_rx_final_de					;
wire [7:0]  	sdi_rx_final_y0					;  
wire [7:0]  	sdi_rx_final_c0					;
wire [7:0]  	sdi_rx_final_y1					;  
wire [7:0]  	sdi_rx_final_c1					;
wire		    sdi_rx_final_g1_de				;
wire [95:0]  	sdi_rx_final_g1_data    		;

reg	 [15:0]		vesa_hcnt						;
reg  [15:0]     vesa_vcnt						;
reg         	vesa_vs							;
reg         	vesa_hs							;
reg         	vesa_de							;
reg  [15:0]		vesa_data						;
//---------------
wire        	yc422_vs_in  					;  
wire        	yc422_hs_in  					;  
wire        	yc422_de_in  					;
wire [15:0] 	yc422_data_in					;

//--------------
wire        	vs_rgb							;  
wire        	hs_rgb							;  
wire        	de_rgb							;  
wire [7:0]  	data_rgb_r						;
wire [7:0]  	data_rgb_g						;
wire [7:0]  	data_rgb_b						;

//-----------------
//monitor rgb input
wire			m_clk							;
wire			m_vs_rgb						;  
wire			m_hs_rgb						;  
wire			m_de_rgb						;  
wire [7:0]  	m_data0_r						;
wire [7:0]  	m_data0_g						;
wire [7:0]  	m_data0_b						;
wire [7:0]  	m_data1_r						;
wire [7:0]  	m_data1_g						;
wire [7:0]  	m_data1_b						;

//=====================================================
GSR GSR(.GSRI(1'b1));

//==============================================  
initial begin
  $fsdbDumpfile("tb.fsdb");
  $fsdbDumpvars;
end

//=====================================================
//pixel_clk
initial
  begin
	sdi_phy_tx_clk   			= 1'b0	;
    sdi_phy_drp_clk          	= 1'b0	;
  end

always  #(PCS_CLK_PERIOD/2.0) sdi_phy_tx_clk 			= ~sdi_phy_tx_clk			;
always  #(DRP_CLK_PERIOD/2.0) sdi_phy_drp_clk 			= ~sdi_phy_drp_clk			;

assign pixel_clock = sdi_phy_tx_clk	;
//=====================================================
//rst_n1
initial
  begin
	rst_n1=1'b0;
	
	#2000;
	rst_n1=1'b1;
end

//==================================================
//video driver
testpattern testpattern_inst
(
	.I_pxl_clk   (pixel_clock        		),//pixel clock
	.I_rst_n     (rst_n1             		),//low active 
	.I_mode      ({1'b0,1'b0,1'b0}  		),//data select
    .I_sqr_width (16'd60             		),
	.I_single_r  (8'd0               		),
	.I_single_g  (8'd255             		),                  //74.25MHz  //148.5MHz 
	.I_single_b  (8'd0               		),                  //1280x720  //1920x1080   
	.I_h_total   (I_h_total          		),//hor total time  // 16'd1650 // 16'd2200  
	.I_h_sync    (I_h_sync           		),//hor sync time   // 16'd40   // 16'd44    
	.I_h_bporch  (I_h_bporch         		),//hor back porch  // 16'd220  // 16'd148   
	.I_h_res     (I_h_res            		),//hor resolution  // 16'd1280 // 16'd1920  
	.I_v_total   (I_v_total          		),//ver total time  // 16'd750  // 16'd1125   
	.I_v_sync    (I_v_sync           		),//ver sync time   // 16'd5    // 16'd5     
	.I_v_bporch  (I_v_bporch         		),//ver back porch  // 16'd20   // 16'd36    
	.I_v_res     (I_v_res            		),//ver resolution  // 16'd720  // 16'd1080   
	.I_hs_pol    (1'b1               		),//HS polarity , 0:negetive ploarity，1：positive polarity
	.I_vs_pol    (1'b1               		),//VS polarity , 0:negetive ploarity，1：positive polarity
    .O_V_cnt     (dr_vs_cnt          		),
    .O_H_cnt     (dr_hs_cnt          		),
	.O_de        (dr_de         	 		),   
	.O_hs        (dr_hs              		),
	.O_vs        (dr_vs              		),
	.O_data_r    (dr_r0            			),   
	.O_data_g    (dr_g0            			),
	.O_data_b    (dr_b0            			)
);

//==============================================
//rgb to yc422
rgb_yc422 rgb_yc422_inst
(

    .pix_clk   (pixel_clock		), 
	
    .rst_n     (rst_n1      	),
    .odd_even  (1'b0       		), //default 0
    .vs_cnt_i  (dr_vs_cnt   	),
    .hs_cnt_i  (dr_hs_cnt   	),
    .fld_i     (1'b0       		),
    .hs_i      (dr_hs      		),
    .vs_i      (dr_vs      		),
    .din_valid (dr_de 			),      
    .r_in      (dr_r0    		),       
    .g_in      (dr_g0    		),       
    .b_in      (dr_b0    		), 
    .vs_cnt_o  (  				),
    .hs_cnt_o  (  				),
    .dout_valid(de_yc      		), 
    .fld_o     (fld_yc     		),
    .hs_o      (hs_yc      		),
    .vs_o      (vs_yc      		),
    .ycbcr422  (data_yc    		)
);

//==============================================
assign sdi_tx_fld  = fld_yc									;
assign sdi_tx_vs   = vs_yc 									;  
assign sdi_tx_hs   = hs_yc 									;  
assign sdi_tx_de   = de_yc 									;
assign sdi_tx_data = {data_yc[7:0],2'd0,data_yc[15:8],2'd0}	;//{C,Y}
    
//=================================================
//SDI IP 








SDI_Encoder_Top SDI_Encoder_Top_inst
(
	.I_rst_n				(rst_n1								), //low active
	.I_level				(I_level							), //2'b00 level a, 2'b01 level b ds, 2'b10 level b dl	
	.I_rate					(I_rate								), //0:SD-SDI, 1:HD-SDI, 2:3G-SDI
	.I_hres					(I_hres								), 
	.I_vres					(I_vres								), 
	.I_ver_fre				(I_ver_fre							), //0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	.I_interlace_trans		(I_interlace_trans					), //0:interlaced，1:progressive
	.I_interlace			(I_interlace						), //0:interlaced，1:progressive
	.I_color				(I_color							), //0:YC, 1:RGB
	.I_mfactor				(I_mfactor							), //0:M=1, 1:M=1.001
	.I_pixbit				(I_pixbit							), //0:10bit, 1:12bit
	.I_pixstruc				(I_pixstruc							), //2'b00:4:2:2, 2'b10:4:4:4, 2'b11:4:4:4:4
	.I_clk					(pixel_clock						), //
	.I_fld					(sdi_tx_fld  						), 
	.I_vs					(sdi_tx_vs   						), //positive polarity
	.I_hs					(sdi_tx_hs   						), //positive polarity
	.I_de					(sdi_tx_de   						), 
	.I_data					(sdi_tx_data 						), //data in, BT656:{10'd0,10bit}, YC422_10b:{C,Y}, other maps:{10bit,10bit}
	.I_audio_g1_de			(sdi_tx_audio_req					),
	.I_audio_g1_data		(96'hba8976_543210_ba8976_543210	),
	
	.O_audio_req			(sdi_tx_audio_req					),																	
	.O_data					(sdi_encoder_data					)  //{Y,C}
);



assign sdi_phy_rx_clk 		= sdi_phy_tx_clk	;
assign sdi_decoder_data		= sdi_encoder_data	;




SDI_Decoder_Top SDI_Decoder_Top_inst
(
	.I_rst_n						(rst_n1									), //low active
	//.I_drp_clk						(sdi_phy_drp_clk						), //
	//.I_q_sel						(1'd0									), //0:q0,1:q1
	//.I_lane_mask     				(lane_mask								), //[0]:lane 0 enable ,[1]:lane 1 enable ,[2]:lane 2 enable ,[3]:lane 3 enable
	//
	//.O_drp_wren      				(sdi_phy_drp_wren						),
	//.O_drp_addr      				(sdi_phy_drp_addr						),
	//.O_drp_wrdata    				(sdi_phy_drp_wrdata						),
	//																	
	//.O_drp_rden      				(sdi_phy_drp_rden						), 
	//.I_drp_rddata    				(sdi_phy_drp_rddata						),
	//.I_drp_rdvld     				(sdi_phy_drp_rdvld						),
	//.I_drp_ready     				(sdi_phy_drp_ready						),  


	
	.I_clk							(sdi_phy_rx_clk							), 
	.I_data							(sdi_decoder_data						), 
	//.I_clk_half						(sdi_phy_rx_clk_half					),
		
	.O_locked						(sdi_rx_locked							),
	.O_level						(sdi_rx_level							), //0:level a  1:level b ds 
			
	.O_clk							(sdi_rx_clk								), //==sdi_phy_rx_clk
	.O_interlace_trans				(										),
	.O_interlace					(										), //0:interlaced, 1:progressive
	.O_rate							(										), //0:SD-SDI, 1:HD-SDI, 2:3G-SDI		
	.O_mfactor						(										),
	.O_hres							(sdi_rx_hres							), //horizontal resolution
	.O_vres							(sdi_rx_vres							), //vertical resolution
	.O_hcnt							(sdi_rx_hcnt							), 
	.O_vcnt							(sdi_rx_vcnt							), 
	.O_f							(sdi_rx_fld								), 
	.O_v							(sdi_rx_vs								), 
	.O_h							(sdi_rx_hs								), 
	.O_de							(sdi_rx_de								), 
	.O_data							(sdi_rx_data							),	//{C,Y}
    .O_audio_g1_de					(sdi_rx_g1_de							),
    .O_audio_g1_data    			(sdi_rx_g1_data    						)

//	.O_level_b_ds_clk           	(sdi_rx_level_b_ds_clk					),
//	.O_level_b_ds_interlace_trans	(										),
//	.O_level_b_ds_interlace     	(										),//0:interlaced, 1:progressive
//	.O_level_b_ds_rate          	(										),//0:SD-SDI, 1:HD-SDI, 2:3G-SDI
//	.O_level_b_ds_mfactor          	(										),	
//	.O_level_b_ds_hres          	(sdi_rx_level_b_ds_hres					),//horizontal resolution
//	.O_level_b_ds_vres          	(sdi_rx_level_b_ds_vres					),//vertical resolution
//	.O_level_b_ds_hcnt          	(sdi_rx_level_b_ds_hcnt 				),
//	.O_level_b_ds_vcnt          	(sdi_rx_level_b_ds_vcnt 				),
//	.O_level_b_ds_f             	(sdi_rx_level_b_ds_fld					),
//	.O_level_b_ds_v             	(sdi_rx_level_b_ds_vs					),
//	.O_level_b_ds_h             	(sdi_rx_level_b_ds_hs					),
//	.O_level_b_ds_de            	(sdi_rx_level_b_ds_de					),
//	.O_level_b_ds_data        		(sdi_rx_level_b_ds_data					), //{C,Y,C,Y}	
//	.O_level_b_ds_audio_g1_de		(sdi_rx_level_b_ds_g1_de				),
//	.O_level_b_ds_audio_g1_data     (sdi_rx_level_b_ds_g1_data				)    		


);   



assign sdi_rx_final_clk			= sdi_rx_clk						;
assign sdi_rx_final_hcnt		= sdi_rx_hcnt						;
assign sdi_rx_final_vcnt		= sdi_rx_vcnt        				;
assign sdi_rx_final_vs			= sdi_rx_vs							;  
assign sdi_rx_final_hs			= sdi_rx_hs							;  
assign sdi_rx_final_de			= sdi_rx_de    						;
assign sdi_rx_final_y0			= sdi_rx_data[09:02]				;
assign sdi_rx_final_c0			= sdi_rx_data[19:12]				;
assign sdi_rx_final_y1			= 8'h00										;
assign sdi_rx_final_c1			= 8'h00										;
assign sdi_rx_final_g1_de		= sdi_rx_g1_de						;
assign sdi_rx_final_g1_data  	= sdi_rx_g1_data    		        ;







always@(posedge sdi_rx_final_clk or negedge rst_n1)
begin
if(!rst_n1)
	begin
	vesa_hcnt <= 16'd0					;
	end
else
	begin
	vesa_hcnt <= sdi_rx_final_hcnt		;	
	end
end

always@(posedge sdi_rx_final_clk or negedge rst_n1)
begin
if(!rst_n1)
	begin
	vesa_vcnt <= 16'd0					;
	end
else
	begin
	vesa_vcnt <= sdi_rx_final_vcnt		;	
	end
end

always@(posedge sdi_rx_final_clk or negedge rst_n1)
begin
if(!rst_n1)
	begin
	vesa_vs <= 1'b0		;
	end
else if(sdi_rx_final_vcnt==16'd1 && sdi_rx_final_hcnt == 16'd88)
	begin
	vesa_vs <= 1'b1		;
	end
else if(sdi_rx_final_vcnt==16'd6 && sdi_rx_final_hcnt == 16'd88)
	begin
	vesa_vs <= 1'b0		;
	end
else
	begin
	vesa_vs <= vesa_vs	;
	end
end

always@(posedge sdi_rx_final_clk or negedge rst_n1)
begin
if(!rst_n1)
	begin
	vesa_hs <= 1'b0		;
	end
else if(sdi_rx_final_hcnt>=16'd88 && sdi_rx_final_hcnt<=16'd131)
	begin
	vesa_hs <= 1'b1		;
	end
else
	begin
	vesa_hs <= 1'b0		;
	end	
end

always@(posedge sdi_rx_final_clk or negedge rst_n1)
begin
if(!rst_n1)
	begin
	vesa_de <= 1'b0										;
	end
else
	begin
	vesa_de <= sdi_rx_final_de							;
	end
end

always@(posedge sdi_rx_final_clk or negedge rst_n1)
begin
if(!rst_n1)
	begin
	vesa_data <= 16'h0									;
	end
else
	begin
	vesa_data <= {sdi_rx_final_y0,sdi_rx_final_c0}		;
	end
end

 
assign yc422_vs_in   = vesa_vs 							;       
assign yc422_hs_in   = vesa_hs 							;       
assign yc422_de_in   = vesa_de     						;
assign yc422_data_in = vesa_data						;



//==============================================
//yc422 to rgb
yc422_rgb yc422_rgb_inst
(
    .rst_ni          (rst_n1       ),          
    .pxclk_i         (sdi_rx_final_clk ),        
    .cb_cr_first_en_i(1'b0         ),//default 0
    .ycbcr422_vs_i   (yc422_vs_in  ),   
    .ycbcr422_hs_i   (yc422_hs_in  ),   
    .ycbcr422_de_i   (yc422_de_in  ),   
    .ycbcr422_data_i (yc422_data_in), 
    .rgb_vs_o        (vs_rgb       ),        
    .rgb_hs_o        (hs_rgb       ),        
    .rgb_de_o        (de_rgb       ),       //---- delay 6 clock     
    .rgb_r_o         (data_rgb_r   ),         
    .rgb_g_o         (data_rgb_g   ),         
    .rgb_b_o         (data_rgb_b   )         
);



//======================================================
//monitor
assign m_clk     = sdi_rx_final_clk   	;		//pixel_clock	;
assign m_vs_rgb  = vs_rgb         	;       //dr_vs		;
assign m_hs_rgb  = hs_rgb         	;       //dr_hs		;
assign m_de_rgb  = de_rgb         	;       //dr_de		;
assign m_data0_r = data_rgb_r     	;       //dr_r0		;
assign m_data0_g = data_rgb_g     	;       //dr_g0		;
assign m_data0_b = data_rgb_b     	;       //dr_b0		;
assign m_data1_r = 8'd0         	;
assign m_data1_g = 8'd0         	;
assign m_data1_b = 8'd0         	;

monitor#
(
  .BMP_OUTPUTED_WIDTH  (BMP_OUTPUTED_WIDTH ),
  .BMP_OUTPUTED_HEIGHT (BMP_OUTPUTED_HEIGHT),
  .BMP_OUTPUTED_NAME   (BMP_OUTPUTED_NAME  ),
  .BMP_OUTPUTED_NUMBER (BMP_OUTPUTED_NUMBER)
)
monitor_inst
(
  .link_i	    (BMP_LINK	), //0,单像素；1，双像素
  .video2bmp_en (rst_n1		),
  .pixel_clock  (m_clk		), 
  .vsync		(m_vs_rgb	), //负极性	   
  .hsync		(m_hs_rgb	), //负极性	   
  .data_valid   (m_de_rgb	), 
  .data0_r	    (m_data0_r	),	
  .data0_g	    (m_data0_g	),
  .data0_b	    (m_data0_b	),
  .data1_r	    (m_data1_r	),	
  .data1_g	    (m_data1_g	),
  .data1_b	    (m_data1_b	)
);
		  
endmodule
