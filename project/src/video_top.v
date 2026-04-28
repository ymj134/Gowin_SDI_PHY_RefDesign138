// ==============0ooo===================================================0ooo===========
// =  Copyright (C) 2014-2025 Gowin Semiconductor Technology Co.,Ltd.
// =					 All rights reserved.
// ====================================================================================
// 
//  __	    __	    __
//  \ \	   /  \	   / /   [File name   ] video_top.v
//   \ \  / /\ \  / /	 [Description ] Video demo
//	  \ \/ /  \ \/ /	 [Timestamp   ] Friday May 26 14:00:30 2019
//	   \  /	   \  /	     [version	  ] 1.0.0
//	    \/	    \/
//
// ==============0ooo===================================================0ooo===========
// Code Revision History :
// ----------------------------------------------------------------------------------
// Ver:	|  Author	| Mod. Date	| Changes Made:
// ----------------------------------------------------------------------------------
// V1.0	| Caojie	 | 31/12/24	 | Initial version 
// ----------------------------------------------------------------------------------
// ==============0ooo===================================================0ooo===========

		

//`define		LAN0
//`define	LAN1
`define	LAN2
//`define	LAN3




	`define		SDI_TX_3G_LEVEL_A_1080P60					
//	`define		SDI_TX_3G_LEVEL_A_1080P50
//	`define		SDI_TX_3G_LEVEL_A_1080P59_94
	
//	`define		SDI_TX_3G_LEVEL_B_DL_1080P60				
//	`define		SDI_TX_3G_LEVEL_B_DL_1080P50
//	`define		SDI_TX_3G_LEVEL_B_DL_1080P59_94		

//	`define		SDI_TX_3G_LEVEL_B_DS_720P60
//	`define		SDI_TX_3G_LEVEL_B_DS_720P50	
//	`define		SDI_TX_3G_LEVEL_B_DS_1080P30
//	`define		SDI_TX_3G_LEVEL_B_DS_1080P25
//	`define		SDI_TX_3G_LEVEL_B_DS_1080P24

//	`define		SDI_TX_3G_LEVEL_B_DS_720P59_94
//	`define		SDI_TX_3G_LEVEL_B_DS_1080P29_97
//	`define		SDI_TX_3G_LEVEL_B_DS_1080P23_98

//	`define		SDI_TX_3G_LEVEL_B_DS_1080I60
//	`define		SDI_TX_3G_LEVEL_B_DS_1080I50
//	`define		SDI_TX_3G_LEVEL_B_DS_1080PSF30
//	`define		SDI_TX_3G_LEVEL_B_DS_1080PSF25
//	`define		SDI_TX_3G_LEVEL_B_DS_1080PSF24

//	`define		SDI_TX_3G_LEVEL_B_DS_1080I59_94
//	`define		SDI_TX_3G_LEVEL_B_DS_1080PSF29_97
//	`define		SDI_TX_3G_LEVEL_B_DS_1080PSF23_98

//	`define 	SDI_RX_3G_LEVEL_B_DS




//	`define  	SDI_TX_HD_720P60
// 	`define    	SDI_TX_HD_720P50
//	`define		SDI_TX_HD_1080P30
//	`define		SDI_TX_HD_1080P25
//	`define		SDI_TX_HD_1080P24

//	`define  	SDI_TX_HD_720P59_94
//	`define		SDI_TX_HD_1080P29_97
//	`define		SDI_TX_HD_1080P23_98

//	`define		SDI_TX_HD_1080I60
//	`define		SDI_TX_HD_1080I50
//	`define		SDI_TX_HD_1080PSF30
//	`define		SDI_TX_HD_1080PSF25
//	`define		SDI_TX_HD_1080PSF24

//	`define		SDI_TX_HD_1080I59_94
//	`define		SDI_TX_HD_1080PSF29_97
//	`define		SDI_TX_HD_1080PSF23_98

	
	`define		ADUIO_LOOP


		



module video_top
(
	input             I_clk_p         		, //200Mhz
	input             I_clk_n         		, //200Mhz	
	input             I_key1          		,
	output     [1:0]  O_led           		,
	
	output			  O_1218_EN_1			,
	output			  O_1218_EN_2			,
	
	output			  O_SFP_TX_DISABLE_1	,
	output			  O_SFP_TX_DISABLE_2	,	

	inout	          IO_adv7513_scl  		,
	inout	          IO_adv7513_sda  		,
	output            O_adv7513_clk   		,
	output            O_adv7513_vs    		,
	output            O_adv7513_hs    		,
	output            O_adv7513_de    		,
	output     [23:0] O_adv7513_data    	,


	
	input			  I_pcm2706_bclk		,//48khz x 64
	input			  I_pcm2706_lrck		,//48khz
	input			  I_pcm2706_dat			,
	
	input			  I_audio_refclk		,//12.288mhz
		
	output			  O_pcm5102_bclk		,//48khz x 64
	output			  O_pcm5102_lrck		,//48khz
	output			  O_pcm5102_dat				
);


`ifdef LAN0
wire[3:0] lane_mask = 4'b0001	;
`endif

`ifdef LAN1
wire[3:0] lane_mask = 4'b0010	;
`endif

`ifdef LAN2
wire[3:0] lane_mask = 4'b0100	;
`endif

`ifdef LAN3
wire[3:0] lane_mask = 4'b1000	;
`endif


`ifdef SDI_TX_3G_LEVEL_A_1080P60					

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

`ifdef SDI_TX_3G_LEVEL_A_1080P59_94

	wire  [1:0]  	I_level  			= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
					
	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080					;
	wire [2:0]  	I_ver_fre   		= 3'd0    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b1    					;//0:M=1，1:M=1.001	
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
	

	

`ifdef SDI_TX_3G_LEVEL_B_DL_1080P60
	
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

	
`ifdef SDI_TX_3G_LEVEL_B_DL_1080P59_94
	
	wire  [1:0]  	I_level  			= 2'b10   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
					
	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080					;
	wire [2:0]  	I_ver_fre   		= 3'd0    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b0    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b1    					;//0:M=1，1:M=1.001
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
	



`ifdef SDI_TX_3G_LEVEL_B_DS_720P60

	wire  [1:0]  	I_level  			= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1280					;
	wire [15:0] 	I_vres      		= 16'd720 					;
	wire [2:0]  	I_ver_fre   		= 3'd0    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b0    					;//0:M=1，1:M=1.001
	wire        	I_pixbit    		= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  		= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   		= 16'd1650					;//hor total time 
	wire [15:0] 	I_h_sync    		= 16'd40  					;//hor sync time
	wire [15:0] 	I_h_bporch  		= 16'd220 					;//hor back porch
	wire [15:0] 	I_h_res     		= 16'd1280					;//hor resolution
	wire [15:0] 	I_v_total   		= 16'd750 					;//ver total time 
	wire [15:0] 	I_v_sync    		= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  		= 16'd20  					;//ver back porch  
	wire [15:0] 	I_v_res     		= 16'd720 					;//ver resolution
	
`endif

`ifdef SDI_TX_3G_LEVEL_B_DS_720P50

	wire  [1:0]  	I_level  			= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1280					;
	wire [15:0] 	I_vres      		= 16'd720 					;
	wire [2:0]  	I_ver_fre   		= 3'd1    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b0    					;//0:M=1，1:M=1.001
	wire        	I_pixbit    		= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  		= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
												
	wire [15:0] 	I_h_total   		= 16'd1980					;//hor total time 
	wire [15:0] 	I_h_sync    		= 16'd40  					;//hor sync time
	wire [15:0] 	I_h_bporch  		= 16'd220 					;//hor back porch
	wire [15:0] 	I_h_res     		= 16'd1280					;//hor resolution
	wire [15:0] 	I_v_total   		= 16'd750 					;//ver total time 
	wire [15:0] 	I_v_sync    		= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  		= 16'd20  					;//ver back porch  
	wire [15:0] 	I_v_res     		= 16'd720 					;//ver resolution									
	
`endif
	
`ifdef SDI_TX_3G_LEVEL_B_DS_1080P30
	
	wire  [1:0]  	I_level  			= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080 					;
	wire [2:0]  	I_ver_fre   		= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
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

`ifdef SDI_TX_3G_LEVEL_B_DS_1080P25
	
	wire  [1:0]  	I_level  			= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080 					;
	wire [2:0]  	I_ver_fre   		= 3'd3    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b0    					;//0:M=1，1:M=1.001
	wire        	I_pixbit    		= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  		= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   		= 16'd2640					;//hor total time 
	wire [15:0] 	I_h_sync    		= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  		= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     		= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   		= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    		= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  		= 16'd36  					;//ver back porch  
	wire [15:0] 	I_v_res     		= 16'd1080					;//ver resolution

`endif

`ifdef SDI_TX_3G_LEVEL_B_DS_1080P24
	
	wire  [1:0]  	I_level  			= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080 					;
	wire [2:0]  	I_ver_fre   		= 3'd4    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b0    					;//0:M=1，1:M=1.001
	wire        	I_pixbit    		= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  		= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   		= 16'd2750					;//hor total time 
	wire [15:0] 	I_h_sync    		= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  		= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     		= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   		= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    		= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  		= 16'd36  					;//ver back porch  
	wire [15:0] 	I_v_res     		= 16'd1080					;//ver resolution

`endif
		
`ifdef SDI_TX_3G_LEVEL_B_DS_720P59_94 

	wire  [1:0]  	I_level  			= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1280					;
	wire [15:0] 	I_vres      		= 16'd720 					;
	wire [2:0]  	I_ver_fre   		= 3'd0    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b1    					;//0:M=1，1:M=1.001
	wire        	I_pixbit    		= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  		= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   		= 16'd1650					;//hor total time 
	wire [15:0] 	I_h_sync    		= 16'd40  					;//hor sync time
	wire [15:0] 	I_h_bporch  		= 16'd220 					;//hor back porch
	wire [15:0] 	I_h_res     		= 16'd1280					;//hor resolution
	wire [15:0] 	I_v_total   		= 16'd750 					;//ver total time 
	wire [15:0] 	I_v_sync    		= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  		= 16'd20  					;//ver back porch  
	wire [15:0] 	I_v_res     		= 16'd720 					;//ver resolution
	
`endif		
				
`ifdef	SDI_TX_3G_LEVEL_B_DS_1080P29_97

	wire  [1:0]  	I_level  			= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080 					;
	wire [2:0]  	I_ver_fre   		= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b1    					;//0:M=1，1:M=1.001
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

`ifdef	SDI_TX_3G_LEVEL_B_DS_1080P23_98

	wire  [1:0]  	I_level  			= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      		= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      		= 16'd1920					;
	wire [15:0] 	I_vres      		= 16'd1080 					;
	wire [2:0]  	I_ver_fre   		= 3'd4    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 	= 1'b1    					;//0:interlaced，1:progressive		
	wire        	I_interlace 		= 1'b1    					;//0:interlaced，1:progressive
	wire        	I_color     		= 1'b0    					;//0:YC，1:RGB
	wire        	I_mfactor   		= 1'b1    					;//0:M=1，1:M=1.001
	wire        	I_pixbit    		= 1'b0    					;//0:10bit，1:12bit
	wire [1:0]  	I_pixstruc  		= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   		= 16'd2750					;//hor total time 
	wire [15:0] 	I_h_sync    		= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  		= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     		= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   		= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    		= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  		= 16'd36  					;//ver back porch  
	wire [15:0] 	I_v_res     		= 16'd1080					;//ver resolution

`endif	

`ifdef SDI_TX_3G_LEVEL_B_DS_1080I60

	wire  [1:0]  	I_level  				= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b0    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001		
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2200					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
	
`endif

`ifdef SDI_TX_3G_LEVEL_B_DS_1080I50

	wire  [1:0]  	I_level  				= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd3    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b0    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001		
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2640					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
	
`endif

`ifdef SDI_TX_3G_LEVEL_B_DS_1080PSF30

	wire  [1:0]  	I_level  				= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2200					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
										
`endif

`ifdef SDI_TX_3G_LEVEL_B_DS_1080PSF25

	wire  [1:0]  	I_level  				= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd3    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2640					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch   
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
										
`endif

`ifdef SDI_TX_3G_LEVEL_B_DS_1080PSF24

	wire  [1:0]  	I_level  				= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd4    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2750					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
										
`endif



`ifdef SDI_TX_3G_LEVEL_B_DS_1080I59_94

	wire  [1:0]  	I_level  				= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b0    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b1    					;//0:M=1，1:M=1.001		
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2200					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch   
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
	
`endif
	
`ifdef SDI_TX_3G_LEVEL_B_DS_1080PSF29_97

	wire  [1:0]  	I_level  				= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b1    					;//0:M=1，1:M=1.001
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2200					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
										
`endif

`ifdef SDI_TX_3G_LEVEL_B_DS_1080PSF23_98

	wire  [1:0]  	I_level  				= 2'b01   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd2    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd4    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b1    					;//0:M=1，1:M=1.001
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2750					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch   
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
										
`endif






`ifdef SDI_TX_HD_720P60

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

`ifdef SDI_TX_HD_720P59_94

	wire  [1:0]  	I_level  				= 2'b00   				;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  	I_rate      			= 3'd1    				;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] 	I_hres      			= 16'd1280				;
	wire [15:0] 	I_vres      			= 16'd720 				;
	wire [2:0]  	I_ver_fre   			= 3'd0    				;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        	I_interlace_trans 		= 1'b1    				;//0:interlaced，1:progressive		
	wire        	I_interlace 			= 1'b1    				;//0:interlaced，1:progressive
	wire        	I_color     			= 1'b0    				;//0:YC，1:RGB
	wire        	I_mfactor   			= 1'b1    				;//0:M=1，1:M=1.001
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

`ifdef SDI_TX_HD_1080P29_97

	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire  [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] I_hres      			= 16'd1920					;
	wire  [15:0] I_vres      			= 16'd1080					;
	wire  [2:0]  I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         I_interlace_trans 		= 1'b1    					;//0:interlaced，1:progressive		
	wire         I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         I_mfactor   			= 1'b1    					;//0:M=1，1:M=1.001	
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

`ifdef SDI_TX_HD_1080P23_98

	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire [15:0] I_hres      			= 16'd1920					;
	wire [15:0] I_vres      			= 16'd1080					;
	wire [2:0]  I_ver_fre   			= 3'd4    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire        I_interlace_trans 		= 1'b1    					;//0:interlaced，1:progressive	
	wire        I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire        I_color     			= 1'b0    					;//0:YC，1:RGB
	wire        I_mfactor   			= 1'b1    					;//0:M=1，1:M=1.001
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





`ifdef SDI_TX_HD_1080I60

	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire  [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] I_hres      			= 16'd1920					;
	wire  [15:0] I_vres      			= 16'd1080					;
	wire  [2:0]  I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         I_interlace 			= 1'b0    					;//0:interlaced，1:progressive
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
	wire [15:0] I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution
 	
`endif

`ifdef SDI_TX_HD_1080I50

	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire  [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] I_hres      			= 16'd1920					;
	wire  [15:0] I_vres      			= 16'd1080					;
	wire  [2:0]  I_ver_fre   			= 3'd3    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         I_interlace 			= 1'b0    					;//0:interlaced，1:progressive
	wire         I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire         I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] I_h_total   			= 16'd2640					;//hor total time 
	wire [15:0] I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution
 	
`endif

`ifdef SDI_TX_HD_1080PSF30

	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire  [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] I_hres      			= 16'd1920					;
	wire  [15:0] I_vres      			= 16'd1080					;
	wire  [2:0]  I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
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
	wire [15:0] I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution
 	
`endif

`ifdef SDI_TX_HD_1080PSF25

	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire  [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] I_hres      			= 16'd1920					;
	wire  [15:0] I_vres      			= 16'd1080					;
	wire  [2:0]  I_ver_fre   			= 3'd3    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire         I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] I_h_total   			= 16'd2640					;//hor total time 
	wire [15:0] I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution
 	
`endif

`ifdef SDI_TX_HD_1080PSF24

	wire  [1:0]  I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl

	wire  [2:0]  I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] I_hres      			= 16'd1920					;
	wire  [15:0] I_vres      			= 16'd1080					;
	wire  [2:0]  I_ver_fre   			= 3'd4    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         I_mfactor   			= 1'b0    					;//0:M=1，1:M=1.001
	wire         I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] I_h_total   			= 16'd2750					;//hor total time 
	wire [15:0] I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] I_v_res     			= 16'd1080					;//ver resolution
 	
`endif



`ifdef SDI_TX_HD_1080I59_94

	wire  [1:0]  	I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b0    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b1    					;//0:M=1，1:M=1.001		
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2200					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
 	
`endif

`ifdef SDI_TX_HD_1080PSF29_97

	wire  [1:0]  	I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd2    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b1    					;//0:M=1，1:M=1.001
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2200					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
 	
`endif


`ifdef SDI_TX_HD_1080PSF23_98

	wire  [1:0]  	I_level  				= 2'b00   					;//2'b00 level a, 2'b01 level b ds, 2'b10 level b dl
	
	wire  [2:0]  	I_rate      			= 3'd1    					;//0:SD-SDI, 1:HD-SDI, 2:3G-SDI, 3:6G-SDI
	wire  [15:0] 	I_hres      			= 16'd1920					;
	wire  [15:0] 	I_vres      			= 16'd1080					;
	wire  [2:0]  	I_ver_fre   			= 3'd4    					;//0:60Hz, 1:50Hz, 2:30Hz, 3:25Hz, 4:24Hz
	wire         	I_interlace_trans 		= 1'b0    					;//0:interlaced，1:progressive		
	wire         	I_interlace 			= 1'b1    					;//0:interlaced，1:progressive
	wire         	I_color     			= 1'b0    					;//0:YC，1:RGB
	wire         	I_mfactor   			= 1'b1    					;//0:M=1，1:M=1.001
	wire         	I_pixbit    			= 1'b0    					;//0:10bit，1:12bit
	wire  [1:0]  	I_pixstruc  			= 2'b00   					;//2'b00:4:2:2，2'b10:4:4:4，2'b11:4:4:4:4
									
	wire [15:0] 	I_h_total   			= 16'd2750					;//hor total time 
	wire [15:0] 	I_h_sync    			= 16'd44  					;//hor sync time
	wire [15:0] 	I_h_bporch  			= 16'd148 					;//hor back porch
	wire [15:0] 	I_h_res     			= 16'd1920					;//hor resolution
	wire [15:0] 	I_v_total   			= 16'd1125					;//ver total time 
	wire [15:0] 	I_v_sync    			= 16'd5   					;//ver sync time  
	wire [15:0] 	I_v_bporch  			= 16'd15  					;//ver back porch  
	wire [15:0] 	I_v_res     			= 16'd1080					;//ver resolution
	
`endif

//------------------------------------
wire 			sdi_phy_tx_clk					/* synthesis syn_keep=1 */;
wire 			sdi_phy_rx_clk					/* synthesis syn_keep=1 */;

wire 			pll_mdclk						;
wire			sys_clk_200m					;
wire         	sclk							/* synthesis syn_keep=1 */;
wire        	pixel_clock						;


//==================================================
wire        	rst_n1							;
wire        	rst_n2							;


//--------------------------
reg  [31:0] 	run_cnt0						;
wire        	running0						;

reg  [31:0] 	run_cnt1						;
wire        	running1						;

//==================================================
reg[31:0]		power_up_cnt					;
reg				power_up_rst_n					;
wire        	adv7513_rst_n1					;
wire        	adv7513_rst_n2					;			

reg[31:0]		sys_5s_cnt						;
reg				sys_5s_change					;

//------------------------------------------
//ADV7513 I2c
wire         	TX_EN_7513						;
wire [2:0]   	WADDR_7513						;
wire [7:0]   	WDATA_7513						;
wire         	RX_EN_7513						;
wire [2:0]   	RADDR_7513						;
wire [7:0]   	RDATA_7513						;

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

wire [7:0]  	dr_r1							; 
wire [7:0]  	dr_g1							;
wire [7:0]  	dr_b1							;
				
reg         	dr_vs_r							;
reg  [9:0]  	dr_cnt_vs						;

//----------------------
wire [15:0] 	vs_cnt_yc						;
wire [15:0] 	hs_cnt_yc						;
wire        	fld_yc							;
wire        	vs_yc							;  
wire        	hs_yc							;  
wire        	de_yc							;
wire [15:0] 	data_yc0						;
wire [15:0] 	data_yc1						;

wire			interlaced_vs					;	
wire			interlaced_hs					;
wire			interlaced_de					;
wire [23:0]		interlaced_data					;
wire [15:0]		interlaced_vs_cnt				;
wire [15:0]     interlaced_hs_cnt		        ;

wire			interlaced_yc_vs				;	
wire			interlaced_yc_hs				;
wire			interlaced_yc_de				;
wire [15:0]		interlaced_yc_data				;

//---------------------
reg        		sdi_tx_fld						;
reg        		sdi_tx_vs						;  
reg        		sdi_tx_hs						;  
reg        		sdi_tx_de						;
reg [39:0] 		sdi_tx_data						;

wire			pcm2706_de						;
wire[31:0]		pcm2706_data					;

wire		    sdi_tx_audio_g1_de				;
wire [12:0]		sdi_tx_audio_g1_clock_phase		;
wire [95:0]  	sdi_tx_audio_g1_data        	;
wire			sdi_tx_audio_req				;//48khz
//-------------
wire[79:0]		sdi_encoder_data				;
wire[87:0]		sdi_decoder_data				;


wire 			sdi_phy_drp_clk					/* synthesis syn_keep=1 */;
wire 			sdi_phy_drp_wren				;
wire [23:0] 	sdi_phy_drp_addr				;
wire [31:0] 	sdi_phy_drp_wrdata				;
		
wire 			sdi_phy_drp_rden				;
wire [31:0] 	sdi_phy_drp_rddata				;
wire 			sdi_phy_drp_rdvld				;
wire 			sdi_phy_drp_ready				;

//-------------
wire			sdi_phy_rx_clk_half				;
wire			sdi_rx_final_clk_phase			;

wire			sdi_rx_locked					;
wire[1:0]		sdi_rx_level					;

wire        	sdi_rx_clk						;
wire			sdi_rx_interlace_trans			;
wire			sdi_rx_interlace				;
wire [15:0] 	sdi_rx_hres						;
wire [15:0] 	sdi_rx_vres             		;
wire [15:0] 	sdi_rx_hcnt 					;
wire [15:0] 	sdi_rx_vcnt 					;
wire        	sdi_rx_fld						;
wire        	sdi_rx_vs						;  
wire        	sdi_rx_hs						;  
wire        	sdi_rx_de						;
wire [19:0] 	sdi_rx_data						;
wire		    sdi_rx_g1_de					;
wire [95:0]  	sdi_rx_g1_data    				;	


wire        	sdi_rx_level_b_ds_clk				;
wire			sdi_rx_level_b_ds_interlace_trans	;
wire			sdi_rx_level_b_ds_interlace			;
wire [15:0] 	sdi_rx_level_b_ds_hres				;
wire [15:0] 	sdi_rx_level_b_ds_vres          	;
wire [15:0] 	sdi_rx_level_b_ds_hcnt 				;
wire [15:0] 	sdi_rx_level_b_ds_vcnt 				;
wire        	sdi_rx_level_b_ds_fld				;
wire        	sdi_rx_level_b_ds_vs				;  
wire        	sdi_rx_level_b_ds_hs				;  
wire        	sdi_rx_level_b_ds_de				;
wire [39:0] 	sdi_rx_level_b_ds_data				;
wire		    sdi_rx_level_b_ds_g1_de				;
wire [95:0]  	sdi_rx_level_b_ds_g1_data    		;	








wire        	sdi_rx_final_clk				;
wire        	sdi_rx_final_interlace_trans	;
wire        	sdi_rx_final_interlace			;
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



wire [15:0] 	sdi_rx_final_htol				;

wire 			audio_ref_clk_div4				;


wire			sdi_rx_audio_buffer_gen_de		;
wire			sdi_rx_audio_buffer_de			;
wire[95:0]    	sdi_rx_audio_buffer_data     	;

wire			pcm5102_bclk					;
wire			pcm5102_lrck   					;
wire			pcm5102_dat						;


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


wire 			audio_refclk_48khz				;




Gowin_OSC Gowin_OSC_inst
(
	//.oscen	(1'b1		), //input oscen
	.oscout	(pll_mdclk	)  //output oscout
);
TLVDS_IBUF      IB_clk_inst   (.O(sys_clk_200m), .I(I_clk_p), .IB(I_clk_n));//200m




sys_pll sys_pll_inst
(
	.init_clk	(pll_mdclk		),
	.clkin	(sys_clk_200m	), 		//input clkin
	.clkout0(sclk			) 		//output clkout0

);


assign pixel_clock 	= sdi_phy_tx_clk			;



sdi_rx_pll sdi_rx_pll_inst 
(
	.init_clk	(pll_mdclk					), 
	.clkin	(sdi_phy_rx_clk				),
	.clkout0(sdi_phy_rx_clk_half		)
	
);



adv7513_pll adv7513_pll_inst
(
	.init_clk	(pll_mdclk					),
    .clkin  (sdi_rx_final_clk      		),  	
    .clkout0(sdi_rx_final_clk_phase     ) 	

);

//===================================================
//上电计数		
always @(posedge sclk)								
begin
if(power_up_cnt < 32'd100_000_000)			//2s
	begin
	power_up_cnt <= power_up_cnt + 1'd1;
	end
else
	begin
	power_up_cnt <= power_up_cnt		;
	end
end



always @(posedge sclk)
begin
if(power_up_cnt < 32'd50_000_000)			
	begin
	power_up_rst_n 	<= 1'b1;
	end
else if((power_up_cnt>=32'd50_000_000)&&(power_up_cnt<32'd100_000_000))
	begin
	power_up_rst_n 	<= 1'b0;
	end
else
	begin
	power_up_rst_n 	<= 1'b1;
	end
end



always @(posedge sclk or negedge rst_n1)								
begin
if(!rst_n1)
	begin
	sys_5s_cnt <= 32'd0					;
	end
else
	begin
	if(sys_5s_cnt < 32'd250_000_000)			//5s
		begin
		sys_5s_cnt <= sys_5s_cnt + 1'd1	;
		end
	else
		begin
		sys_5s_cnt <= 32'd0					;
		end	
	end
end


always @(posedge sclk or negedge rst_n1)								
begin
if(!rst_n1)
	begin
	sys_5s_change <= 1'b0					;
	end
else
	begin
	
	if(sdi_rx_level==2'b01) 						//lbds
		begin
		if(sys_5s_cnt == 32'd250_000_000)			//5s
			begin
			sys_5s_change <= ~sys_5s_change		;
			end
		else
			begin
			sys_5s_change <= sys_5s_change		;
			end		
		end
	else
		begin
		sys_5s_change <= 1'b0					;
		end
		
	end
end










//==================================================
key_debounceN #
(
	.DEBCNT1 (32'd50000000 ),//1s
	.DEBCNT2 (32'd100000000) //2s
) 
key_debounceN_inst0
(
	.clk       (sclk   						), 
	.rst_n     (1'b1    					), 
	.key_in    (I_key1 && power_up_rst_n  	),//I_rst_n ), 
	.key_n_out1(rst_n1  					),
	.key_n_out2(rst_n2  					)
);

key_debounceN #
(
	.DEBCNT1 (32'd50000000 ),//1s
	.DEBCNT2 (32'd100000000) //2s
) 
key_debounceN_adv7513
(
	.clk       (sclk   							), 
	.rst_n     (1'b1    						), 
	.key_in    (~sdi_rx_locked  			),
	.key_n_out1(adv7513_rst_n1  				),
	.key_n_out2(adv7513_rst_n2  				)
);

//===================================================
//LED灯测试
always @(posedge pixel_clock or negedge rst_n1)
begin
	if(!rst_n1)
		run_cnt0 <= 32'd0;
	else if(run_cnt0 >= 32'd148_500_000)
		run_cnt0 <= 32'd0;
	else
		run_cnt0 <= run_cnt0 + 1'b1;
end

assign  running0 = (run_cnt0 < 32'd74_250_000) ? 1'b1 : 1'b0;

always @(posedge sdi_rx_final_clk or negedge rst_n1)
begin
	if(!rst_n1)
		run_cnt1 <= 32'd0;
	else if(run_cnt1 >= 32'd148_500_000)
		run_cnt1 <= 32'd0;
	else
		run_cnt1 <= run_cnt1 + 1'b1;
end

assign  running1 = (run_cnt1 < 32'd74_250_000) ? 1'b1 : 1'b0;


assign  O_led[0] = running0	;
assign  O_led[1] = running1	;

 
//=========================================================================
// ADV7513 I2c 初始化
  adv7513_iic_init 	    adv7513_iic_init_inst0
  (
      .I_CLK              ( sclk                  			),
      .I_RESETN           ( rst_n1 && adv7513_rst_n1    	),//low active
	  .start              ( rst_n2 && adv7513_rst_n2    	),
      .O_TX_EN            ( TX_EN_7513            			),
      .O_WADDR            ( WADDR_7513            			),
      .O_WDATA            ( WDATA_7513            			),
      .O_RX_EN            ( RX_EN_7513            			),
      .O_RADDR            ( RADDR_7513            			),
      .I_RDATA            ( RDATA_7513            			),
      .cstate_flag        (                       			),
      .error_flag         (                       			)
  );



  I2C_MASTER_Top        I2C_MASTER_Top_inst0
  (
      .I_CLK              ( sclk                 			),
      .I_RESETN           ( rst_n2 && adv7513_rst_n2        ),//low active
      .I_TX_EN            ( TX_EN_7513            			),
      .I_WADDR            ( WADDR_7513            			),
      .I_WDATA            ( WDATA_7513            			),
      .I_RX_EN            ( RX_EN_7513            			),
      .I_RADDR            ( RADDR_7513            			),
      .O_RDATA            ( RDATA_7513            			),
      .O_IIC_INT          (                       			),
      .SCL                ( IO_adv7513_scl           		),
      .SDA                ( IO_adv7513_sda           		)
  );
  
        
//===========================================================================
//testpattern
testpattern testpattern_inst0
(
	.I_pxl_clk   (pixel_clock        		),//pixel clock
	.I_rst_n     (rst_n1             		),//low active 	
	.I_mode      ({1'b0,1'b0,dr_cnt_vs[7]}  ),//data select		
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

testpattern testpattern_inst1
(
	.I_pxl_clk   (pixel_clock        		),//pixel clock
	.I_rst_n     (rst_n1             		),//low active 
	.I_mode      ({1'b0,1'b0,!dr_cnt_vs[7]} ),//data select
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
    .O_V_cnt     (          				),
    .O_H_cnt     (          				),
	.O_de        (         	 				),   
	.O_hs        (              			),
	.O_vs        (              			),
	.O_data_r    (dr_r1            			),   
	.O_data_g    (dr_g1            			),
	.O_data_b    (dr_b1            			)
);



always@(posedge pixel_clock)
begin
dr_vs_r<=dr_vs;
end

always@(posedge pixel_clock or negedge rst_n1)
begin
if(!rst_n1)
	dr_cnt_vs<=10'd0;
else if(dr_vs_r && !dr_vs) 	//vs24 falling edge
	dr_cnt_vs<=dr_cnt_vs+1'b1;
end 

//==============================================
//rgb to yc422
rgb_yc422 rgb_yc422_inst0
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
    .ycbcr422  (data_yc0    	)
);

rgb_yc422 rgb_yc422_inst1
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
    .r_in      (dr_r1    		),       
    .g_in      (dr_g1    		),       
    .b_in      (dr_b1    		), 
    .vs_cnt_o  (  				),
    .hs_cnt_o  (  				),
    .dout_valid(      			), 
    .fld_o     (     			),
    .hs_o      (      			),
    .vs_o      (      			),
    .ycbcr422  (data_yc1    	)
);






interlaced_gen_1080 interlaced_gen_1080_inst
( 
	.I_rst_n				(rst_n1					),//低有效
	.I_clk					(pixel_clock			),
	.I_h_total   			(I_h_total 				),//hor total time 
	.I_h_sync    			(I_h_sync  				),//hor sync time
	.I_h_bporch  			(I_h_bporch				),//hor back porch
	.I_h_res     			(I_h_res   				),//hor resolution

	.O_vs					(interlaced_vs			),	
	.O_hs					(interlaced_hs			),
	.O_de					(interlaced_de			),
	.O_data					(interlaced_data		),
	.O_vs_cnt				(interlaced_vs_cnt		),
	.O_hs_cnt		        (interlaced_hs_cnt		)
);	



				
rgb_yc422 rgb_yc422_i
(

    .pix_clk   (pixel_clock						), 
					
    .rst_n     (rst_n1      					),
    .odd_even  (1'b0       						), //default 0
    .vs_cnt_i  (   								),
    .hs_cnt_i  (   								),
    .fld_i     (1'b0       						),
    .hs_i      (interlaced_hs      				),
    .vs_i      (interlaced_vs      				),
    .din_valid (interlaced_de 					),      
    .r_in      (interlaced_data[23:16]    		),       
    .g_in      (interlaced_data[15: 8]    		),       
    .b_in      (interlaced_data[ 7: 0]    		), 
    .vs_cnt_o  (  								),
    .hs_cnt_o  (  								),
    .dout_valid(interlaced_yc_de      			), 
    .fld_o     (     							),
    .hs_o      (interlaced_yc_hs      			),
    .vs_o      (interlaced_yc_vs      			),
    .ycbcr422  (interlaced_yc_data    			)
);


//==============================================

always@(posedge pixel_clock or negedge rst_n1)
begin
if(!rst_n1)
	begin
	sdi_tx_fld  	<= 1'b0		;
	sdi_tx_vs   	<= 1'b0		;
	sdi_tx_hs   	<= 1'b0		;
	sdi_tx_de   	<= 1'b0		;
	sdi_tx_data		<= 40'h0	;
	end
else
	begin
		
	if(I_level==2'b10)	//lbdl			
		begin			
		sdi_tx_fld  <= 1'b0											; 
		sdi_tx_vs   <= vs_yc 										;
		sdi_tx_hs   <= hs_yc 										;
		sdi_tx_de   <= de_yc 										;
		sdi_tx_data <= {	10'h0									,			
							10'h0									,
                       		data_yc0[7:0]	,2'd1					,
                       		data_yc0[15:8]	,2'd1			
                       		}										;//{C,Y,C,Y}
		
				
		end		
	else							
		begin		
		if(I_interlace_trans)		
			begin		
			sdi_tx_fld  <= 1'b0										; 
			sdi_tx_vs   <= vs_yc 									;
			sdi_tx_hs   <= hs_yc 									;
			sdi_tx_de   <= de_yc 									;
			if(I_level==2'b01)	////lbds
				begin
				sdi_tx_data <= {				
									data_yc1[7:0]	,2'd1			,
									data_yc1[15:8]	,2'd1			,
									data_yc0[7:0]	,2'd1			,
									data_yc0[15:8]	,2'd1			
									}								;//{C,Y,C,Y} 				
				end
			else				//la
				begin
				sdi_tx_data <= {				
									8'h0,2'd1						,
									8'h0,2'd1						,
									data_yc0[7:0]	,2'd1			,
									data_yc0[15:8]	,2'd1			
									}								;//{C,Y,C,Y} 					
				end
			end
		else										////i or psf
			begin



			sdi_tx_fld  <= 1'b0										;	
			sdi_tx_vs   <= interlaced_yc_vs    						;
			sdi_tx_hs   <= interlaced_yc_hs    						;
			sdi_tx_de   <= interlaced_yc_de    						;
			sdi_tx_data <= {	10'h0								,			
								10'h0								,
								interlaced_yc_data[7:0],2'd1		,
								interlaced_yc_data[15:8],2'd1
								}									;//{C,Y,C,Y}									
			end
		end		
	end
end













i2s_sample_pcm2706 i2s_sample_pcm2706_inst
( 	
	.I_rst_n         		(rst_n1							),//low active
	.I_bclk					(I_pcm2706_bclk					),
	.I_lrck					(I_pcm2706_lrck					),
	.I_din					(I_pcm2706_dat					),
				
	.O_de					(pcm2706_de						),							
	.O_lr_data				(pcm2706_data					)							

);



//pcm2706是左右各16bit，所以低8bit用0填充 使用 I2S Interface Output
//sdi 1组4声道的位宽是96bit，1组双声道是48bit





sdi_audio_buffer_pro #
(		
	.DATA_WIDE			(96)	
)
sdi_audio_buffer_pro_tx_inst
(
	.I_rst_n        (rst_n1																),   

`ifdef ADUIO_LOOP
	.I_wr_clk      	(sdi_rx_final_clk													),
	.I_de			(sdi_rx_final_g1_de													), 	
	.I_data     	(sdi_rx_final_g1_data												),	
`else									
	.I_wr_clk      	(I_pcm2706_bclk														),
	.I_de			(pcm2706_de															), 	
	.I_data     	({48'h0,pcm2706_data[31:16],8'h0,pcm2706_data[15:0],8'h0}			),	
`endif
	
	.I_rd_clk      	(pixel_clock														),
	.I_rd_en		(sdi_tx_audio_req													),
	.O_de			(sdi_tx_audio_g1_de													),
	.O_data     	(sdi_tx_audio_g1_data												)	

);
//=================================================
//SDI IP (Scramble Out and Scramble In)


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
	.I_audio_g1_de			(sdi_tx_audio_g1_de					),
	.I_audio_g1_data		(sdi_tx_audio_g1_data				),
	
	.O_audio_req			(sdi_tx_audio_req					),																	
	.O_data					(sdi_encoder_data					)  //{Y,C}
);



SerDes_Top SerDes_Top_inst
(
	.SDI_PHY_Top_pma_rst_n_i		(rst_n1							), 

	.SDI_PHY_Top_pcs_tx_rst_i		(!rst_n1						),
	.SDI_PHY_Top_tx_fifo_wren_i		(1'b1							),
	.SDI_PHY_Top_tx_data_i			(sdi_encoder_data				), 
	.SDI_PHY_Top_tx_clk_o			(sdi_phy_tx_clk					), 
  	
	.SDI_PHY_Top_pcs_rx_rst_i		(!rst_n1						),
	.SDI_PHY_Top_rx_fifo_rden_i     (1'b1							),	
	.SDI_PHY_Top_rx_clk_o			(sdi_phy_rx_clk					), 
	.SDI_PHY_Top_rx_data_o			(sdi_decoder_data				), 

 
	.SDI_PHY_Top_drp_clk_o			(sdi_phy_drp_clk								),
	.SDI_PHY_Top_drp_wren_i			(sdi_phy_drp_wren								),
	.SDI_PHY_Top_drp_addr_i			(sdi_phy_drp_addr								),
	.SDI_PHY_Top_drp_wrdata_i		(sdi_phy_drp_wrdata								),
																			 
	.SDI_PHY_Top_drp_rden_i			(sdi_phy_drp_rden								),
	.SDI_PHY_Top_drp_rddata_o		(sdi_phy_drp_rddata								),
	.SDI_PHY_Top_drp_rdvld_o		(sdi_phy_drp_rdvld								),
	.SDI_PHY_Top_drp_ready_o		(sdi_phy_drp_ready								),
	 
	 
	.SDI_PHY_Top_drp_strb_i			(8'hff											),	
	.SDI_PHY_Top_drp_resp_o			()
	
	
);








   	



SDI_Decoder_Top SDI_Decoder_Top_inst
(
	.I_rst_n								(rst_n1									), //low active
	.I_drp_clk								(sdi_phy_drp_clk						), //
	.I_q_sel								(1'd0									), //0:q0,1:q1
	.I_lane_mask     						(lane_mask								), //[0]:lane 0 enable ,[1]:lane 1 enable ,[2]:lane 2 enable ,[3]:lane 3 enable
			
	.O_drp_wren      						(sdi_phy_drp_wren						),
	.O_drp_addr      						(sdi_phy_drp_addr						),
	.O_drp_wrdata    						(sdi_phy_drp_wrdata						),
																				
	.O_drp_rden      						(sdi_phy_drp_rden						), 
	.I_drp_rddata    						(sdi_phy_drp_rddata						),
	.I_drp_rdvld     						(sdi_phy_drp_rdvld						),
	.I_drp_ready     						(sdi_phy_drp_ready						),  
		
		
			
		
		
		
	.I_clk									(sdi_phy_rx_clk							), 
	.I_data									(sdi_decoder_data						), 
	.I_clk_half								(sdi_phy_rx_clk_half					),
				
		
	.O_locked								(sdi_rx_locked							),
	.O_level								(sdi_rx_level							), //0:level a  1:level b ds  2:level b dl 
					
	.O_clk									(sdi_rx_clk								), //==sdi_phy_rx_clk
	.O_interlace_trans						(sdi_rx_interlace_trans					), //0:interlaced, 1:progressive
	.O_interlace							(sdi_rx_interlace						), //0:interlaced, 1:progressive
	.O_rate									(										), //0:SD-SDI, 1:HD-SDI, 2:3G-SDI
	.O_mfactor								(										), //0:normal, 1: rate/1.001	
	.O_hres									(sdi_rx_hres							), //horizontal resolution
	.O_vres									(sdi_rx_vres							), //vertical resolution
	.O_hcnt									(sdi_rx_hcnt							), 
	.O_vcnt									(sdi_rx_vcnt							), 
	.O_f									(sdi_rx_fld								), 
	.O_v									(sdi_rx_vs								), 
	.O_h									(sdi_rx_hs								), 
	.O_de									(sdi_rx_de								), 
	.O_data									(sdi_rx_data							),	//{C,Y}
    .O_audio_g1_de							(sdi_rx_g1_de							),
    .O_audio_g1_data    					(sdi_rx_g1_data    						),
		
	.O_level_b_ds_clk           			(sdi_rx_level_b_ds_clk					),
	.O_level_b_ds_interlace_trans			(sdi_rx_level_b_ds_interlace_trans		),//0:interlaced, 1:progressive
	.O_level_b_ds_interlace     			(sdi_rx_level_b_ds_interlace			),//0:interlaced, 1:progressive
	.O_level_b_ds_rate          			(										),//0:SD-SDI, 1:HD-SDI, 2:3G-SDI
	.O_level_b_ds_mfactor          			(										),//0:normal, 1: rate/1.001		
	.O_level_b_ds_hres          			(sdi_rx_level_b_ds_hres					),//horizontal resolution
	.O_level_b_ds_vres          			(sdi_rx_level_b_ds_vres					),//vertical resolution
	.O_level_b_ds_hcnt          			(sdi_rx_level_b_ds_hcnt 				),
	.O_level_b_ds_vcnt          			(sdi_rx_level_b_ds_vcnt 				),
	.O_level_b_ds_f             			(sdi_rx_level_b_ds_fld					),
	.O_level_b_ds_v             			(sdi_rx_level_b_ds_vs					),
	.O_level_b_ds_h             			(sdi_rx_level_b_ds_hs					),
	.O_level_b_ds_de            			(sdi_rx_level_b_ds_de					),
	.O_level_b_ds_data        				(sdi_rx_level_b_ds_data					), //{C,Y,C,Y}	
	.O_level_b_ds_audio_g1_de				(sdi_rx_level_b_ds_g1_de				),
	.O_level_b_ds_audio_g1_data     		(sdi_rx_level_b_ds_g1_data				)    		


);    
























`ifdef SDI_RX_3G_LEVEL_B_DS

assign sdi_rx_final_clk	    		= sdi_rx_level_b_ds_clk						;
assign sdi_rx_final_interlace_trans = sdi_rx_level_b_ds_interlace_trans			;
assign sdi_rx_final_interlace		= sdi_rx_level_b_ds_interlace				;
assign sdi_rx_final_hcnt			= sdi_rx_level_b_ds_hcnt					;
assign sdi_rx_final_vcnt			= sdi_rx_level_b_ds_vcnt        			;
assign sdi_rx_final_vs				= sdi_rx_level_b_ds_vs						;  
assign sdi_rx_final_hs				= sdi_rx_level_b_ds_hs						;  
assign sdi_rx_final_de				= sdi_rx_level_b_ds_de    					;
assign sdi_rx_final_y0				= sdi_rx_level_b_ds_data[09:02]				;
assign sdi_rx_final_c0				= sdi_rx_level_b_ds_data[19:12]				;
assign sdi_rx_final_y1				= sdi_rx_level_b_ds_data[29:22]				;
assign sdi_rx_final_c1				= sdi_rx_level_b_ds_data[39:32]				;
assign sdi_rx_final_g1_de			= sdi_rx_level_b_ds_g1_de					;
assign sdi_rx_final_g1_data  		= sdi_rx_level_b_ds_g1_data    		        ;

`else

assign sdi_rx_final_clk				= sdi_rx_clk								;
assign sdi_rx_final_interlace_trans = sdi_rx_interlace_trans					;
assign sdi_rx_final_interlace		= sdi_rx_interlace							;
assign sdi_rx_final_hcnt			= sdi_rx_hcnt								;
assign sdi_rx_final_vcnt			= sdi_rx_vcnt        						;
assign sdi_rx_final_vs				= sdi_rx_vs									;  
assign sdi_rx_final_hs				= sdi_rx_hs									;  
assign sdi_rx_final_de				= sdi_rx_de    								;
assign sdi_rx_final_y0				= sdi_rx_data[09:02]						;
assign sdi_rx_final_c0				= sdi_rx_data[19:12]						;
assign sdi_rx_final_y1				= 8'h00										;
assign sdi_rx_final_c1				= 8'h00										;
assign sdi_rx_final_g1_de			= sdi_rx_g1_de								;
assign sdi_rx_final_g1_data  		= sdi_rx_g1_data    		        		;

`endif



i2s_clkdiv4 i2s_clkdiv4_inst0
(
	.resetn	(rst_n1					),
	.hclkin	(I_audio_refclk			), 	
	.calib	(1'b1					),	
	.clkout	(audio_ref_clk_div4		) 
);	



sdi_audio_buffer_pro #
(		
	.DATA_WIDE			(96)	
)
sdi_audio_buffer_pro_rx_inst
(
	.I_rst_n        (rst_n1											), 
	
	.I_wr_clk     	(sdi_rx_final_clk								),
	.I_de			(sdi_rx_final_g1_de								), 	
	.I_data     	(sdi_rx_final_g1_data							),
									

	
	.I_rd_clk      	(audio_ref_clk_div4								),
	.I_rd_en		(sdi_rx_audio_buffer_gen_de						),
	.O_de			(sdi_rx_audio_buffer_de							),
	.O_data     	(sdi_rx_audio_buffer_data     					)	

);

//使用 I2S Interface Output
i2s_output_pcm5102 i2s_output_pcm5102_inst
( 	
	.I_rst_n         		(rst_n1									),//low active
	.I_ref_clk_div4			(audio_ref_clk_div4						),	
	.O_gen_de				(sdi_rx_audio_buffer_gen_de				),	
	.I_de					(sdi_rx_audio_buffer_de					),
	.I_din					(sdi_rx_audio_buffer_data[47:0]			),
						
										
	.O_bclk					(pcm5102_bclk							),							
	.O_lrck					(pcm5102_lrck							),						
	.O_dout					(pcm5102_dat							)	


);





htol_cal htol_cal_inst
( 
	.I_rst_n    (rst_n1				),//low active
	.I_clk      (sdi_rx_final_clk	),
	.I_h		(sdi_rx_final_hs	),
				
	.O_htol		(sdi_rx_final_htol	)					

);
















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
else
	begin
	
	if(sdi_rx_level!=2'd2)
		begin
		if(sdi_rx_final_interlace_trans)		//p
			begin
			if(sdi_rx_final_vcnt==16'd1 && sdi_rx_final_hcnt == 16'd88)
				begin
				vesa_vs <= 1'b1		;
				end
			else if(sdi_rx_final_vcnt==16'd6 && sdi_rx_final_hcnt == 16'd88)
				begin
				vesa_vs <= 1'b0		;
				end		
			end
		else									//i or psf
			begin
			if(sdi_rx_final_vcnt==16'd1 && sdi_rx_final_hcnt == 16'd88)
				begin
				vesa_vs <= 1'b1		;
				end
			else if(sdi_rx_final_vcnt==16'd6 && sdi_rx_final_hcnt == 16'd88)
				begin
				vesa_vs <= 1'b0		;
				end
			else if(sdi_rx_final_vcnt==16'd563 && sdi_rx_final_hcnt == 16'd88 + {1'b0,sdi_rx_final_htol[15:1]})
				begin
				vesa_vs <= 1'b1		;
				end
			else if(sdi_rx_final_vcnt==16'd568 && sdi_rx_final_hcnt == 16'd88 + {1'b0,sdi_rx_final_htol[15:1]})
				begin
				vesa_vs <= 1'b0		;
				end	
			else
				begin
				vesa_vs <= vesa_vs	;
				end		
			end
		end
	else
		begin
		if(sdi_rx_final_vcnt==16'd1 && sdi_rx_final_hcnt == 16'd88)
			begin
			vesa_vs <= 1'b1		;
			end
		else if(sdi_rx_final_vcnt==16'd6 && sdi_rx_final_hcnt == 16'd88)
			begin
			vesa_vs <= 1'b0		;
			end			
		end
			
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
	vesa_data <= 16'h0										;
	end
else
	begin
	
	if(!sys_5s_change)
		begin
		vesa_data <= {sdi_rx_final_y0,sdi_rx_final_c0}		;
		end
	else
		begin
		vesa_data <= {sdi_rx_final_y1,sdi_rx_final_c1}		;	
		end
		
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
    .rst_ni          (rst_n1       			),          
    .pxclk_i         (sdi_rx_final_clk 		),        
    .cb_cr_first_en_i(1'b0         			),//default 0
    .ycbcr422_vs_i   (yc422_vs_in  			),   
    .ycbcr422_hs_i   (yc422_hs_in  			),   
    .ycbcr422_de_i   (yc422_de_in  			),   
    .ycbcr422_data_i (yc422_data_in			), 
    .rgb_vs_o        (vs_rgb       			),        
    .rgb_hs_o        (hs_rgb       			),        
    .rgb_de_o        (de_rgb       			),//---- delay 6 clock     
    .rgb_r_o         (data_rgb_r   			),         
    .rgb_g_o         (data_rgb_g   			),         
    .rgb_b_o         (data_rgb_b   			)         
);


assign O_adv7513_data 	 	= {data_rgb_r,data_rgb_g,data_rgb_b}	;//{r,g,b}
assign O_adv7513_vs      	= vs_rgb								;
assign O_adv7513_hs      	= hs_rgb								;
assign O_adv7513_de 	 	= de_rgb								;
assign O_adv7513_clk     	= sdi_rx_final_clk_phase				;










     



assign O_1218_EN_1		  		= 1'b1					;  	
assign O_1218_EN_2		  		= 1'b1					;  

assign O_SFP_TX_DISABLE_1		= 1'b0					;
assign O_SFP_TX_DISABLE_2		= 1'b0					;	

assign O_pcm5102_bclk			= pcm5102_bclk			;
assign O_pcm5102_lrck       	= pcm5102_lrck	        ;
assign O_pcm5102_dat	    	= pcm5102_dat	        ;

endmodule