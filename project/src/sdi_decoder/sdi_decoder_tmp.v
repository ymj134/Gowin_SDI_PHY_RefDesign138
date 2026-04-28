//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: Template file for instantiation
//Tool Version: V1.9.12.01 (64-bit)
//IP Version: 1.4
//Part Number: GW5AST-LV138FPG676AC2/I1
//Device: GW5AST-138
//Device Version: C
//Created Time: Fri Jan 16 17:57:02 2026

//Change the instance name and port connections to the signal names
//--------Copy here to design--------

	SDI_Decoder_Top your_instance_name(
		.I_rst_n(I_rst_n), //input I_rst_n
		.I_drp_clk(I_drp_clk), //input I_drp_clk
		.I_q_sel(I_q_sel), //input I_q_sel
		.I_lane_mask(I_lane_mask), //input [3:0] I_lane_mask
		.O_drp_wren(O_drp_wren), //output O_drp_wren
		.O_drp_addr(O_drp_addr), //output [23:0] O_drp_addr
		.O_drp_wrdata(O_drp_wrdata), //output [31:0] O_drp_wrdata
		.O_drp_rden(O_drp_rden), //output O_drp_rden
		.I_drp_rddata(I_drp_rddata), //input [31:0] I_drp_rddata
		.I_drp_rdvld(I_drp_rdvld), //input I_drp_rdvld
		.I_drp_ready(I_drp_ready), //input I_drp_ready
		.I_clk(I_clk), //input I_clk
		.I_data(I_data), //input [87:0] I_data
		.I_clk_half(I_clk_half), //input I_clk_half
		.O_locked(O_locked), //output O_locked
		.O_level(O_level), //output [1:0] O_level
		.O_clk(O_clk), //output O_clk
		.O_interlace_trans(O_interlace_trans), //output O_interlace_trans
		.O_interlace(O_interlace), //output O_interlace
		.O_rate(O_rate), //output [2:0] O_rate
		.O_mfactor(O_mfactor), //output O_mfactor
		.O_hres(O_hres), //output [15:0] O_hres
		.O_vres(O_vres), //output [15:0] O_vres
		.O_hcnt(O_hcnt), //output [15:0] O_hcnt
		.O_vcnt(O_vcnt), //output [15:0] O_vcnt
		.O_f(O_f), //output O_f
		.O_v(O_v), //output O_v
		.O_h(O_h), //output O_h
		.O_de(O_de), //output O_de
		.O_data(O_data), //output [19:0] O_data
		.O_audio_g1_de(O_audio_g1_de), //output O_audio_g1_de
		.O_audio_g1_data(O_audio_g1_data), //output [95:0] O_audio_g1_data
		.O_level_b_ds_clk(O_level_b_ds_clk), //output O_level_b_ds_clk
		.O_level_b_ds_interlace_trans(O_level_b_ds_interlace_trans), //output O_level_b_ds_interlace_trans
		.O_level_b_ds_interlace(O_level_b_ds_interlace), //output O_level_b_ds_interlace
		.O_level_b_ds_rate(O_level_b_ds_rate), //output [2:0] O_level_b_ds_rate
		.O_level_b_ds_mfactor(O_level_b_ds_mfactor), //output O_level_b_ds_mfactor
		.O_level_b_ds_hres(O_level_b_ds_hres), //output [15:0] O_level_b_ds_hres
		.O_level_b_ds_vres(O_level_b_ds_vres), //output [15:0] O_level_b_ds_vres
		.O_level_b_ds_hcnt(O_level_b_ds_hcnt), //output [15:0] O_level_b_ds_hcnt
		.O_level_b_ds_vcnt(O_level_b_ds_vcnt), //output [15:0] O_level_b_ds_vcnt
		.O_level_b_ds_f(O_level_b_ds_f), //output O_level_b_ds_f
		.O_level_b_ds_v(O_level_b_ds_v), //output O_level_b_ds_v
		.O_level_b_ds_h(O_level_b_ds_h), //output O_level_b_ds_h
		.O_level_b_ds_de(O_level_b_ds_de), //output O_level_b_ds_de
		.O_level_b_ds_data(O_level_b_ds_data), //output [39:0] O_level_b_ds_data
		.O_level_b_ds_audio_g1_de(O_level_b_ds_audio_g1_de), //output O_level_b_ds_audio_g1_de
		.O_level_b_ds_audio_g1_data(O_level_b_ds_audio_g1_data) //output [95:0] O_level_b_ds_audio_g1_data
	);

//--------Copy end-------------------
